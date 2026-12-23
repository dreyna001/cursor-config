"""Windows-side bridge to the WSL shift-left setup.

Windows Claude and Windows git work on WSL repos through \\\\wsl.localhost\\<distro>\\... paths.
This bridge runs the real checks inside WSL, so the logic exists in one place only.

Source: cursor-config/global/shift-left/windows/. The WSL sync script deploys it to %USERPROFILE%\\.claude\\hooks.

  python wsl_bridge.py pre-commit   Called by %USERPROFILE%/.git-hooks-wsl/pre-commit.
                                    Exit 100 = not a WSL repo (the caller keeps normal Windows behavior).
  python wsl_bridge.py post-edit    Claude PostToolUse hook. Exit 2 = problems (stderr goes to Claude).
  python wsl_bridge.py sync         Claude SessionStart hook. Copies WSL rules and skills to Windows.
"""
import json
import os
import re
import subprocess
import sys

DEFAULT_DISTRO = os.environ.get("SHIFTLEFT_WSL_DISTRO", "Ubuntu")
UNC_RE = re.compile(r"^(?:\\\\|//)wsl(?:\.localhost|\$)[\\/]([^\\/]+)(.*)$", re.IGNORECASE)
NOT_WSL = 100


def to_linux(path):
    """'\\\\wsl.localhost\\Ubuntu\\home\\x' -> ('Ubuntu', '/home/x'). Not a WSL path -> (None, None)."""
    m = UNC_RE.match(path or "")
    if not m:
        return None, None
    return m.group(1), (m.group(2).replace("\\", "/") or "/")


def wsl(distro, args, **kw):
    return subprocess.run(["wsl.exe", "-d", distro, *args], **kw)


def pre_commit():
    top = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True, text=True)
    distro, linux_top = to_linux(top.stdout.strip())
    if not distro:
        return NOT_WSL
    env = dict(os.environ)
    index = os.environ.get("GIT_INDEX_FILE", "")
    if index:
        # git commit -a and git commit <paths> use a temporary index. Pass it to WSL git.
        _d, linux_index = to_linux(index)
        env["SL_INDEX"] = linux_index or index.replace("\\", "/")
        env["WSLENV"] = (env.get("WSLENV", "") + ":SL_INDEX").lstrip(":")
    script = 'if [ -n "${SL_INDEX:-}" ]; then export GIT_INDEX_FILE="$SL_INDEX"; fi; exec "$HOME/.git-hooks/pre-commit"'
    r = wsl(distro, ["--cd", linux_top, "--", "bash", "-lc", script], env=env)
    if r.returncode not in (0, 1):
        print(f"[shift-left] BLOCKED: could not run the WSL pre-commit hook (exit {r.returncode}).", file=sys.stderr)
        return 1
    return r.returncode


def post_edit():
    raw = sys.stdin.buffer.read()
    try:
        data = json.loads(raw)
    except Exception:
        return 0
    ti = data.get("tool_input") or {}
    key = "file_path" if ti.get("file_path") else "notebook_path"
    win_path = ti.get(key)
    distro, linux_path = to_linux(win_path)
    if not distro:
        return 0  # Windows-side files: no checks (the setup is for WSL repos only).
    ti[key] = linux_path
    r = wsl(distro, ["--cd", "~", "--", "python3", ".claude/hooks/post_edit_check.py"],
            input=json.dumps(data).encode(), capture_output=True)
    err = r.stderr.decode(errors="replace").replace(linux_path, win_path)
    if r.returncode == 2:
        sys.stderr.write(err)
        return 2
    return 0  # Never block an edit because the bridge itself failed.


def sync():
    try:
        wsl(DEFAULT_DISTRO, ["--cd", "~", "--", "bash", ".claude/hooks/sync_to_windows.sh"],
            capture_output=True, timeout=120)
    except Exception:
        pass
    return 0  # Never block a session start.


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    sys.exit({"pre-commit": pre_commit, "post-edit": post_edit, "sync": sync}.get(cmd, lambda: 0)())
