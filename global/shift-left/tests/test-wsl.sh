#!/bin/bash
# Tests for the shift-left hooks. Uses a throwaway repo in /tmp. Safe to run again.
set -u
LOG="$HOME/.cache/shiftleft/setup/test.log"
mkdir -p "$(dirname "$LOG")" || exit 1
exec >"$LOG" 2>&1
export PATH="$HOME/.local/bin:$PATH"

T=$(mktemp -d /tmp/shiftleft-test-XXXXXX)
cd "$T" || exit 1
git init -q
git config user.email "test@example.invalid"
git config user.name "shift-left test"
results=()
check() { # name expected_rc actual_rc
  if { [ "$2" = 0 ] && [ "$3" = 0 ]; } || { [ "$2" != 0 ] && [ "$3" != 0 ]; }; then results+=("PASS  $1 (exit $3)"); else results+=("FAIL  $1 (expected $2, got $3)"); fi
}
fake_token() { echo "ghp_$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 36)"; }

echo "##### T1 clean commit"
echo 'print("hello")' > app.py
git add app.py; git commit -qm "clean"; check "T1 clean commit is allowed" 0 $?

echo "##### T2 secret in staged file"
echo "GITHUB_TOKEN = \"$(fake_token)\"" > config.py
git add config.py; git commit -qm "secret"; check "T2 staged secret is blocked" 1 $?
git reset -q HEAD config.py; rm -f config.py

echo "##### T3 secret only in working tree (staged copy is clean)"
echo 'X = 1' > settings.py; git add settings.py
echo "TOKEN = \"$(fake_token)\"" >> settings.py
git commit -qm "staged clean"; check "T3 unstaged secret does not block (scan uses staged content)" 0 $?
git checkout -q -- settings.py

echo "##### T4 vulnerable dependency"
echo 'django==2.2.0' > requirements.txt
git add requirements.txt; git commit -qm "vuln dep"; check "T4 vulnerable dependency is blocked" 1 $?
git reset -q HEAD requirements.txt

echo "##### T5 dependency with no known high/critical CVE"
echo 'six==1.17.0' > requirements.txt
git add requirements.txt; git commit -qm "safe dep"; check "T5 safe dependency is allowed" 0 $?

echo "##### T6 repo-local pre-commit and commit-msg still run"
printf '#!/bin/sh\ntouch "%s/local-pre-commit-ran"\n' "$T" > .git/hooks/pre-commit
printf '#!/bin/sh\ntouch "%s/local-commit-msg-ran"\n' "$T" > .git/hooks/commit-msg
chmod +x .git/hooks/pre-commit .git/hooks/commit-msg
echo 'print("two")' > two.py; git add two.py; git commit -qm "forward"; rc=$?
[ $rc -eq 0 ] && [ -f "$T/local-pre-commit-ran" ] && [ -f "$T/local-commit-msg-ran" ]; check "T6 repo-local hooks are forwarded" 0 $?

echo "##### T7 repo-local hook does not run when the global check blocks"
rm -f "$T/local-pre-commit-ran"
echo "K = \"$(fake_token)\"" > leak.py; git add leak.py; git commit -qm "leak"; rc=$?
[ $rc -ne 0 ] && [ ! -f "$T/local-pre-commit-ran" ]; check "T7 block stops before the repo-local hook" 0 $?
git reset -q HEAD leak.py; rm -f leak.py

echo "##### Existing findings (committed with --no-verify to simulate an old repo)"
rm -f .git/hooks/pre-commit .git/hooks/commit-msg
mkdir -p legacy
printf 'DB_URL = "postgres://admin:%s@db.internal:5432/app"\nGH = "%s"\nA = 1\n' "Zx9$(tr -dc 'a-z0-9' </dev/urandom | head -c 12)" "$(fake_token)" > legacy/old_secret.py
printf 'django==2.2.0\n' > legacy/requirements.txt
git add legacy; git commit -qm "legacy" --no-verify

echo "##### T8 edit an unrelated line in a file with an old secret"
sed -i 's/^A = 1$/A = 2/' legacy/old_secret.py
git add legacy/old_secret.py; git commit -qm "unrelated edit"; check "T8 old secret in file does not block an unrelated edit" 0 $?

echo "##### T9 add a new secret to the same file"
echo "NEW = \"$(fake_token)\"" >> legacy/old_secret.py
git add legacy/old_secret.py; git commit -qm "new secret"; check "T9 new secret line is blocked" 1 $?
git reset -q HEAD legacy/old_secret.py; git checkout -q -- legacy/old_secret.py

echo "##### T10 rename a file with an old secret"
git mv legacy/old_secret.py legacy/renamed_secret.py; git commit -qm "rename"; check "T10 rename without new lines is allowed" 0 $?

echo "##### T11 add a safe dependency to a file with an old vulnerable one"
printf 'six==1.17.0\n' >> legacy/requirements.txt
git add legacy/requirements.txt; git commit -qm "add safe dep"; check "T11 old vulnerability does not block a safe addition" 0 $?

echo "##### T12 add a new vulnerable dependency to the same file"
printf 'pyyaml==5.3\n' >> legacy/requirements.txt
git add legacy/requirements.txt; git commit -qm "add vuln dep"; check "T12 new vulnerable dependency is blocked" 1 $?
git reset -q HEAD legacy/requirements.txt; git checkout -q -- legacy/requirements.txt

echo "##### T13 known fake value with trufflehog:ignore"
echo "FIXTURE = \"$(fake_token)\"  # trufflehog:ignore" > fixture.py
git add fixture.py; git commit -qm "fixture"; check "T13 trufflehog:ignore line is allowed" 0 $?

echo "##### T14 new binary file with a secret"
python3 -c 'import sys, zipfile; zipfile.ZipFile("blob.zip", "w", zipfile.ZIP_DEFLATED).writestr("k.txt", "K = \"%s\"\n" % sys.argv[1])' "$(fake_token)"
git add blob.zip; git commit -qm "zip"; check "T14 secret inside a new zip is blocked" 1 $?
git reset -q HEAD blob.zip; rm -f blob.zip

echo "##### Claude post-edit hook"
H="$HOME/.claude/hooks/post_edit_check.py"
hook() { printf '{"tool_name":"Edit","tool_input":{"file_path":"%s"}}' "$1" | python3 "$H"; }
echo 'def f(:' > bad.py;      hook "$T/bad.py";   check "C1 Python syntax error is reported" 2 $?
echo 'def f(): return 1' > good.py; hook "$T/good.py"; check "C2 valid Python passes" 0 $?
echo '{"a": 1,}' > bad.json;  hook "$T/bad.json"; check "C3 invalid JSON is reported" 2 $?
echo 'if then fi' > bad.sh;   hook "$T/bad.sh";   check "C4 shell syntax error is reported" 2 $?
echo 'hello' > notes.txt;     hook "$T/notes.txt"; check "C5 unchecked file type passes" 0 $?

echo
echo "===== RESULTS"
printf '%s\n' "${results[@]}"
cd / && rm -rf "$T"
echo "TEST DONE"
