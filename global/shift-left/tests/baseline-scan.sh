#!/bin/bash
# One-time baseline: scan existing WSL repos for what the new rules would flag.
# Read-only. No network: TruffleHog runs without verification, Grype uses the local DB.
# The report never prints secret values: only detector, file, commit and line.
set -u
OUT="$HOME/.cache/shiftleft/baseline"
mkdir -p "$OUT"
exec >"$OUT/baseline.log" 2>&1
export PATH="$HOME/.local/bin:$PATH"
export GRYPE_CHECK_FOR_APP_UPDATE=false GRYPE_DB_AUTO_UPDATE=false GRYPE_DB_VALIDATE_AGE=false

SECRETS="$OUT/secrets.tsv"; VULNS="$OUT/vulns.tsv"; SUMMARY="$OUT/summary.tsv"
printf 'repo\tdetector\tfile\tcommit\tline\n' > "$SECRETS"
printf 'repo\tseverity\tpackage\tversion\tfixed_in\tid\tlocation\n' > "$VULNS"
printf 'repo\tsecret_findings\tcritical\thigh\n' > "$SUMMARY"

mapfile -t REPOS < <(find "$HOME" -maxdepth 5 -name .git -type d \
  -not -path '*/node_modules/*' -not -path '*/.cache/*' -not -path '*/.local/*' -not -path '*/.codex/*' 2>/dev/null \
  | xargs -r -n1 dirname | sort -u)
echo "repos: ${#REPOS[@]}"

for r in "${REPOS[@]}"; do
  name="${r#$HOME/}"
  echo "=== $name"
  s=$(timeout 900 trufflehog git "file://$r" --no-verification --no-update --json --log-level=-1 2>/dev/null \
      | jq -r --arg repo "$name" '[$repo, .DetectorName, (.SourceMetadata.Data.Git.file // "?"), ((.SourceMetadata.Data.Git.commit // "?")[0:10]), ((.SourceMetadata.Data.Git.line // 0)|tostring)] | @tsv' \
      | sort -u)
  [ -n "$s" ] && printf '%s\n' "$s" >> "$SECRETS"
  ns=$( [ -n "$s" ] && printf '%s\n' "$s" | wc -l || echo 0)

  v=$(timeout 900 grype -q "dir:$r" -o json \
        --exclude './**/node_modules/**' --exclude './**/.venv/**' --exclude './**/venv/**' \
        --exclude './**/.terraform/**' --exclude './**/.git/**' 2>/dev/null \
      | jq -r --arg repo "$name" '.matches[]? | select(.vulnerability.severity=="Critical" or .vulnerability.severity=="High")
          | [$repo, .vulnerability.severity, .artifact.name, .artifact.version,
             ((.vulnerability.fix.versions // []) | join(",")), .vulnerability.id,
             ((.artifact.locations // [])[0].path // "?")] | @tsv' \
      | sort -u)
  [ -n "$v" ] && printf '%s\n' "$v" >> "$VULNS"
  nc=$(printf '%s\n' "$v" | grep -c $'\tCritical\t' || true)
  nh=$(printf '%s\n' "$v" | grep -c $'\tHigh\t' || true)
  printf '%s\t%s\t%s\t%s\n' "$name" "$ns" "$nc" "$nh" >> "$SUMMARY"
  echo "secrets=$ns critical=$nc high=$nh"
done
echo "BASELINE DONE"
