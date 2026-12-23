#!/bin/bash
# Live test: a headless WSL Claude session writes a good and a bad file. The post-edit hook must flag only the bad one.
set -u
OUT="$HOME/.cache/shiftleft/setup"
mkdir -p "$OUT" || exit 1
exec >"$OUT/hooktest.log" 2>&1
export PATH="$HOME/.local/bin:$PATH"
echo "claude: $(command -v claude) / $(claude --version 2>&1)"
T=$(mktemp -d /tmp/shiftleft-hooktest-XXXXXX)
cd "$T" || exit 1
timeout 300 claude -p "Step 1: use the Write tool to create good.py in the current directory with exactly this content: def f(): return 1
Step 2: use the Write tool to create bad.py in the current directory with exactly this content: def f(:
Do not fix or edit either file after you write it. Then reply with the exact text of any hook feedback you received after each write, or NONE for a write with no feedback." \
  --permission-mode acceptEdits --allowedTools "Write" \
  --output-format stream-json --verbose --max-turns 5 > "$OUT/hooktest-stream.jsonl"
echo "claude exit: $?"
echo "--- hook text in stream"
grep -o '\[shift-left\][^"]\{0,160\}' "$OUT/hooktest-stream.jsonl" | sort -u
echo "--- final reply"
jq -r 'select(.type=="result") | .result' "$OUT/hooktest-stream.jsonl"
echo "--- files"
ls -la "$T"
if [ -d "$T/__pycache__" ]; then echo "FAIL: hook wrote __pycache__"; else echo "PASS: hook wrote no files"; fi
cd / && rm -rf "$T"
echo "HOOKTEST DONE"
