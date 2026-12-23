#!/bin/bash
# Copies the WSL Claude rules and skills, and the Windows bridge files, to the Windows profile.
# Windows Claude sessions on \\wsl.localhost repos then follow the same rules and run the same checks.
# Windows cannot link to WSL folders without admin rights, so this copies. One-way: WSL -> Windows.
# Runs at each Windows Claude session start (SessionStart hook). Copies only when something changed.
set -u
HERE="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
SHIFT_LEFT="$(dirname "$HERE")"
SRC="$HOME/.claude"

# Windows profile folder, for example /mnt/c/Users/<name>. Cached after the first lookup.
CACHE="$HOME/.cache/shiftleft/windows-home"
WIN_HOME="${SHIFTLEFT_WINDOWS_HOME:-}"
if [ -z "$WIN_HOME" ] && [ -s "$CACHE" ]; then WIN_HOME="$(cat "$CACHE")"; fi
if [ -z "$WIN_HOME" ]; then
  wp="$(cd /mnt/c 2>/dev/null && cmd.exe /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r')"
  [ -n "$wp" ] && WIN_HOME="$(wslpath "$wp")" && mkdir -p "$(dirname "$CACHE")" && echo "$WIN_HOME" > "$CACHE"
fi
DST="$WIN_HOME/.claude"
[ -n "$WIN_HOME" ] && [ -d "$DST/skills" ] || exit 0

STAMP="$DST/.wsl-sync-stamp"
MAN="$DST/.wsl-sync-manifest"
if [ -f "$STAMP" ] && [ -z "$(find -L "$SRC/CLAUDE.md" "$SRC/skills" "$SHIFT_LEFT/windows" -newer "$STAMP" -print -quit 2>/dev/null)" ]; then
  exit 0
fi

# 1. Windows bridge and Windows git hooks.
mkdir -p "$DST/hooks" "$WIN_HOME/.git-hooks-wsl"
cp "$SHIFT_LEFT/windows/wsl_bridge.py" "$DST/hooks/wsl_bridge.py.tmp" && mv -f "$DST/hooks/wsl_bridge.py.tmp" "$DST/hooks/wsl_bridge.py"
cp "$SHIFT_LEFT/windows/git-hooks/pre-commit" "$SHIFT_LEFT/windows/git-hooks/_forward" "$WIN_HOME/.git-hooks-wsl/"
for h in applypatch-msg pre-applypatch post-applypatch pre-merge-commit prepare-commit-msg commit-msg \
         post-commit pre-rebase post-checkout post-merge pre-push post-rewrite pre-auto-gc push-to-checkout; do
  cp "$SHIFT_LEFT/windows/git-hooks/_forward" "$WIN_HOME/.git-hooks-wsl/$h"
done

# 2. Rules: replace the managed section of the Windows CLAUDE.md. Keep everything outside the markers.
# (An @import of a separate file does not load in Windows Claude, so the text goes in directly.)
python3 - "$SRC/CLAUDE.md" "$DST/CLAUDE.md" <<'PY'
import os
import sys
src, dst = sys.argv[1], sys.argv[2]
BEGIN, END = "<!-- BEGIN wsl-sync", "<!-- END wsl-sync -->"
if not os.path.isfile(dst):
    sys.exit(0)
rules = open(src, encoding="utf-8").read().rstrip("\n")
# Demote headings one level so the WSL rules sit under the Windows "# WSL rules" heading.
rules = "\n".join(("#" + l) if l.startswith("#") else l for l in rules.split("\n"))
text = open(dst, encoding="utf-8").read()
b, e = text.find(BEGIN), text.find(END)
if b == -1 or e == -1 or e < b:
    sys.exit(0)  # Markers missing: do not touch the file.
b_end = text.index("\n", b) + 1
new = text[:b_end] + rules + "\n" + text[e:]
if new != text:
    tmp = dst + ".sync-tmp"
    with open(tmp, "w", encoding="utf-8", newline="\n") as f:
        f.write(new)
    os.replace(tmp, dst)
PY

# 3. Skills.
new_man=$(mktemp)
for d in "$SRC/skills"/*/; do
  name=$(basename "$d")
  [ -f "$d/SKILL.md" ] || continue
  tmp="$DST/skills/.$name.sync-tmp"
  rm -rf "$tmp"
  if cp -rL "$d" "$tmp" 2>/dev/null; then
    rm -rf "$DST/skills/$name" && mv "$tmp" "$DST/skills/$name"
    echo "$name" >> "$new_man"
  else
    rm -rf "$tmp"
  fi
done
# Remove skills that an earlier sync copied but that no longer exist in WSL. Never touch Windows-only skills.
if [ -f "$MAN" ]; then
  comm -23 <(sort -u "$MAN") <(sort -u "$new_man") | while IFS= read -r n; do
    [ -n "$n" ] && rm -rf "$DST/skills/$n"
  done
fi
mv -f "$new_man" "$MAN"
rm -f "$DST/CLAUDE.wsl.md"
touch "$STAMP"
