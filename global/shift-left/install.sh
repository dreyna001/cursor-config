#!/bin/bash
# Installs the shift-left hooks from this folder. Run in WSL. Safe to run again.
#   bash ~/cursor-config/global/shift-left/install.sh
# Installs TruffleHog and Grype to ~/.local/bin (checksums verified), links the hooks from this
# repo into ~/.git-hooks and ~/.claude/hooks, and sets the WSL and Windows git core.hooksPath.
# It does not edit settings.json or CLAUDE.md. It reports what is missing there.
set -uo pipefail
HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
BIN="$HOME/.local/bin"
BACKUP="$HOME/.cache/shiftleft/backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BIN" "$HOME/.cache/shiftleft" "$HOME/.claude/hooks"
ok() { printf '  ok    %s\n' "$*"; }
todo() { printf '  TODO  %s\n' "$*"; }

install_release() {
  local repo=$1 name=$2 dl json tag asset sums expected actual
  if [ -x "$BIN/$name" ]; then ok "$name already installed: $("$BIN/$name" --version 2>&1 | head -1)"; return 0; fi
  dl=$(mktemp -d "$HOME/.cache/shiftleft/dl-$name-XXXXXX")
  json=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest") || { echo "$name: release lookup failed"; return 1; }
  tag=$(jq -r .tag_name <<<"$json")
  asset=$(jq -r '.assets[] | select(.name|test("_linux_amd64\\.tar\\.gz$")) | .browser_download_url' <<<"$json" | head -1)
  sums=$(jq -r '.assets[] | select(.name|test("checksums\\.txt$")) | .browser_download_url' <<<"$json" | head -1)
  [ -n "$asset" ] && [ -n "$sums" ] || { echo "$name: asset or checksums not found"; return 1; }
  curl -fsSL -o "$dl/pkg.tar.gz" "$asset" && curl -fsSL -o "$dl/sums.txt" "$sums" || { echo "$name: download failed"; return 1; }
  expected=$(grep " $(basename "$asset")\$" "$dl/sums.txt" | awk '{print $1}')
  actual=$(sha256sum "$dl/pkg.tar.gz" | awk '{print $1}')
  if [ -z "$expected" ] || [ "$expected" != "$actual" ]; then echo "$name: CHECKSUM MISMATCH, not installed"; return 1; fi
  tar -xzf "$dl/pkg.tar.gz" -C "$dl" "$name" || { echo "$name: extract failed"; return 1; }
  install -m 0755 "$dl/$name" "$BIN/$name" && rm -rf "$dl"
  ok "$name $tag installed (sha256 $actual)"
}

# Replace a path with a symlink into this repo. Back up a real file or folder first.
link() { # target link_path
  local target=$1 path=$2
  if [ -L "$path" ] && [ "$(readlink -f "$path")" = "$(readlink -f "$target")" ]; then ok "$path -> $target"; return; fi
  if [ -e "$path" ] || [ -L "$path" ]; then mkdir -p "$BACKUP" && mv "$path" "$BACKUP/" && echo "  moved old $path to $BACKUP/"; fi
  ln -s "$target" "$path" && ok "$path -> $target"
}

echo "== Tools"
install_release trufflesecurity/trufflehog trufflehog || echo "  FAILED trufflehog"
install_release anchore/grype grype || echo "  FAILED grype"
if GRYPE_CHECK_FOR_APP_UPDATE=false "$BIN/grype" db update >/dev/null 2>&1; then
  touch "$HOME/.cache/shiftleft/grype-db-updated"; ok "grype vulnerability database current"
else
  echo "  WARN  grype db update failed (offline?)"
fi

echo "== WSL git hooks"
chmod 0755 "$HERE/git-hooks/pre-commit" "$HERE/git-hooks/_forward"
link "$HERE/git-hooks" "$HOME/.git-hooks"
cur=$(git config --global --get core.hooksPath || true)
if [ -n "$cur" ] && [ "$cur" != "$HOME/.git-hooks" ]; then todo "core.hooksPath is $cur. Not changed."
else git config --global core.hooksPath "$HOME/.git-hooks" && ok "core.hooksPath = $HOME/.git-hooks"; fi

echo "== WSL Claude hooks"
chmod 0755 "$HERE/claude-hooks/"*
link "$HERE/claude-hooks/post_edit_check.py" "$HOME/.claude/hooks/post_edit_check.py"
link "$HERE/claude-hooks/sync_to_windows.sh" "$HOME/.claude/hooks/sync_to_windows.sh"
if jq -e '.hooks.PostToolUse[]?.hooks[]?.command | select(test("post_edit_check.py"))' "$HOME/.claude/settings.json" >/dev/null 2>&1; then
  ok "~/.claude/settings.json has the PostToolUse hook"
else
  todo "add a PostToolUse hook to ~/.claude/settings.json: python3 \"\$HOME/.claude/hooks/post_edit_check.py\" (matcher Edit|Write|MultiEdit|NotebookEdit). See README.md."
fi

echo "== Windows side"
if command -v cmd.exe >/dev/null 2>&1; then
  rm -f "$HOME/.cache/shiftleft/windows-home"
  WIN_HOME="$(wslpath "$(cd /mnt/c && cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r')")"
  if [ -d "$WIN_HOME/.claude/skills" ]; then
    rm -f "$WIN_HOME/.claude/.wsl-sync-stamp"
    bash "$HERE/claude-hooks/sync_to_windows.sh" && ok "synced rules, skills and bridge files to $WIN_HOME"
    wcur=$(cd /mnt/c && git.exe config --global --get core.hooksPath 2>/dev/null | tr -d '\r' || true)
    want="$(cd /mnt/c && cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r' | tr '\\' '/')/.git-hooks-wsl"
    if [ -n "$wcur" ] && [ "$wcur" != "$want" ]; then todo "Windows core.hooksPath is $wcur. Not changed."
    elif (cd /mnt/c && git.exe config --global core.hooksPath "$want"); then ok "Windows core.hooksPath = $want"
    else todo "set Windows git: git config --global core.hooksPath $want"; fi
    grep -q 'wsl_bridge.py' "$WIN_HOME/.claude/settings.json" 2>/dev/null \
      && ok "Windows settings.json has the bridge hooks" \
      || todo "add the SessionStart and PostToolUse bridge hooks to $WIN_HOME/.claude/settings.json. See README.md."
    grep -q 'BEGIN wsl-sync' "$WIN_HOME/.claude/CLAUDE.md" 2>/dev/null \
      && ok "Windows CLAUDE.md has the wsl-sync markers" \
      || todo "add the wsl-sync markers to $WIN_HOME/.claude/CLAUDE.md. See README.md."
  else
    todo "no Windows ~/.claude/skills folder. Skipped the Windows side."
  fi
else
  echo "  skip  not WSL (no cmd.exe)"
fi
echo "Done. Test with: bash $HERE/tests/test-wsl.sh"
