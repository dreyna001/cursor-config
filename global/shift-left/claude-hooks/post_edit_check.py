#!/usr/bin/env python3
"""Claude Code PostToolUse hook: run fast checks on each file that Claude edits.

Exit 0 = no problems, or no check applies. Exit 2 = problems. Claude receives stderr.
The hook uses only tools that already exist in the project or on PATH. It installs nothing.
"""
import json
import os
import shutil
import subprocess
import sys
import traceback

TIMEOUT = 90


def find_root(path, markers):
    d = os.path.dirname(os.path.abspath(path))
    while True:
        if any(os.path.exists(os.path.join(d, m)) for m in markers):
            return d
        parent = os.path.dirname(d)
        if parent == d:
            return None
        d = parent


def local_bin(root, name):
    if not root:
        return None
    for cand in (
        os.path.join(root, "node_modules", ".bin", name),
        os.path.join(root, ".venv", "bin", name),
        os.path.join(root, "venv", "bin", name),
    ):
        if os.path.isfile(cand) and os.access(cand, os.X_OK):
            return cand
    return None


def run(cmd, cwd=None):
    try:
        p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=TIMEOUT)
    except subprocess.TimeoutExpired:
        return None  # Do not block on a slow check.
    except OSError as e:
        return f"{cmd[0]}: {e}"
    if p.returncode != 0:
        return (p.stdout + p.stderr).strip() or f"{os.path.basename(cmd[0])} exit {p.returncode}"
    return None


def syntax_check_py(path):
    """Compile in memory. Unlike py_compile, this writes no __pycache__ into the project."""
    try:
        with open(path, "rb") as f:
            compile(f.read(), path, "exec", dont_inherit=True)
    except SyntaxError as e:
        return "".join(traceback.format_exception_only(type(e), e)).strip()
    except Exception as e:
        return f"Python check error: {e}"
    return None


def main():
    try:
        data = json.load(sys.stdin)
    except Exception:
        return 0
    ti = data.get("tool_input") or {}
    path = ti.get("file_path") or ti.get("notebook_path")
    if not path or not os.path.isfile(path):
        return 0

    ext = os.path.splitext(path)[1].lower()
    problems = []

    if ext == ".py":
        root = find_root(path, ["pyproject.toml", "setup.cfg", "setup.py", ".git"])
        problems.append(syntax_check_py(path))
        ruff = local_bin(root, "ruff") or shutil.which("ruff")
        if ruff:
            problems.append(run([ruff, "check", path], cwd=root))

    elif ext in (".js", ".mjs", ".cjs", ".jsx", ".ts", ".tsx", ".mts", ".cts"):
        root = find_root(path, ["package.json", ".git"])
        node = shutil.which("node")
        if node and ext in (".js", ".mjs", ".cjs"):
            problems.append(run([node, "--check", path]))
        eslint = local_bin(root, "eslint")
        if eslint:
            problems.append(run([eslint, path], cwd=root))
        tsc = local_bin(root, "tsc")
        if tsc and ext in (".ts", ".tsx", ".mts", ".cts") and os.path.isfile(os.path.join(root, "tsconfig.json")):
            problems.append(run([tsc, "--noEmit", "-p", root], cwd=root))

    elif ext == ".json":
        try:
            with open(path, encoding="utf-8-sig") as f:
                json.load(f)
        except Exception as e:
            problems.append(f"Invalid JSON: {e}")

    elif ext in (".sh", ".bash"):
        bash = shutil.which("bash")
        if bash:
            problems.append(run([bash, "-n", path]))

    problems = [p for p in problems if p]
    if problems:
        print(f"[shift-left] Checks failed for {path}:\n" + "\n\n".join(problems), file=sys.stderr)
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
