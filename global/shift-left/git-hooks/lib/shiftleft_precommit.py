#!/usr/bin/env python3
"""Shift-left pre-commit checks. Called by ~/.git-hooks/pre-commit.

Blocks only NEW problems that this commit introduces:
  1. Secrets: TruffleHog scans only the lines that this commit adds.
     Binary files have no line diff, so TruffleHog scans the full staged file.
  2. Dependencies: Grype scans each staged dependency file and its HEAD version.
     Only high or critical findings that are not in the HEAD version block the commit.

No network calls, except a Grype DB refresh at most once a day.
Exit 0 = allow. Exit 1 = block.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time

HOME = os.path.expanduser("~")
BIN = os.path.join(HOME, ".local", "bin")
STAMP = os.path.join(HOME, ".cache", "shiftleft", "grype-db-updated")
DAY = 24 * 3600
BLOCK_SEVERITIES = {"Critical", "High"}
DEP_RE = re.compile(
    r"(^|/)(package\.json|package-lock\.json|npm-shrinkwrap\.json|yarn\.lock|pnpm-lock\.yaml|bun\.lock"
    r"|requirements[^/]*\.txt|Pipfile\.lock|poetry\.lock|uv\.lock|pyproject\.toml|setup\.py"
    r"|go\.mod|go\.sum|Cargo\.lock|Gemfile\.lock|composer\.lock|pom\.xml|build\.gradle(\.kts)?"
    r"|gradle\.lockfile|packages\.lock\.json|[^/]*\.csproj)$"
)


def say(msg):
    print(f"[shift-left] {msg}", file=sys.stderr)


def tool(name):
    p = shutil.which(name)
    if p:
        return p
    p = os.path.join(BIN, name)
    return p if os.access(p, os.X_OK) else None


def git_bytes(*args, check=True):
    return subprocess.run(["git", *args], capture_output=True, check=check).stdout


def staged_entries():
    """Return (src, dst, is_binary) for each added, copied, modified or renamed staged file."""
    out = git_bytes("diff", "--cached", "--numstat", "-z", "-M", "--diff-filter=ACMR")
    parts = out.split(b"\0")
    entries, i = [], 0
    while i < len(parts):
        head = parts[i]
        if not head:
            i += 1
            continue
        added, _deleted, path = head.split(b"\t", 2)
        if path == b"":  # rename or copy: the next two fields are src and dst
            src, dst = parts[i + 1], parts[i + 2]
            i += 3
        else:
            src = dst = path
            i += 1
        entries.append((os.fsdecode(src), os.fsdecode(dst), added == b"-"))
    return entries


def write(root, rel, data):
    target = os.path.join(root, rel)
    os.makedirs(os.path.dirname(target), exist_ok=True)
    with open(target, "wb") as f:
        f.write(data)


def added_lines(src, dst):
    paths = [src] if src == dst else [src, dst]
    diff = git_bytes("diff", "--cached", "-U0", "--no-color", "--no-ext-diff", "-M", "--", *paths)
    out, in_hunk = [], False
    for line in diff.split(b"\n"):
        if line.startswith(b"diff --git"):
            in_hunk = False
        elif line.startswith(b"@@"):
            in_hunk = True
        elif in_hunk and line.startswith(b"+"):
            out.append(line[1:])
    return b"\n".join(out) + b"\n" if out else b""


# --- 1. Secrets -------------------------------------------------------------
def scan_secrets(entries, work):
    th = tool("trufflehog")
    if not th:
        say("BLOCKED: TruffleHog not found.")
        return False
    root = os.path.join(work, "added")
    os.makedirs(root)
    n = 0
    for src, dst, binary in entries:
        data = git_bytes("show", f":{dst}") if binary else added_lines(src, dst)
        if data:
            write(root, dst, data)
            n += 1
    if n == 0:
        return True
    rc = subprocess.run([th, "filesystem", root, "--no-verification", "--no-update", "--fail", "--log-level=-1"]).returncode
    if rc == 183:
        say("BLOCKED: TruffleHog found possible secrets in what this commit adds (see above).")
        say("Remove the secret. Use an environment variable or a secret store.")
        say("For a known fake value in a test fixture, add a 'trufflehog:ignore' comment on that line.")
        return False
    if rc != 0:
        say(f"BLOCKED: TruffleHog failed with exit code {rc}.")
        return False
    return True


# --- 2. Dependencies --------------------------------------------------------
def grype_findings(grype, root):
    """Return {(location, package, vuln_id): row} for high and critical findings."""
    p = subprocess.run([grype, "-q", "-o", "json", f"dir:{root}"], capture_output=True, text=True)
    if p.returncode != 0:
        raise RuntimeError(p.stderr.strip() or f"grype exit {p.returncode}")
    found = {}
    for m in json.loads(p.stdout or "{}").get("matches", []):
        v, a = m.get("vulnerability", {}), m.get("artifact", {})
        if v.get("severity") not in BLOCK_SEVERITIES:
            continue
        loc = ((a.get("locations") or [{}])[0]).get("path", "?")
        key = (loc, a.get("name", "?"), v.get("id", "?"))
        fix = ",".join((v.get("fix") or {}).get("versions") or []) or "none"
        found[key] = (v.get("severity"), a.get("name", "?"), a.get("version", "?"), fix, v.get("id", "?"), loc)
    return found


def refresh_db(grype, env):
    try:
        fresh = os.path.isfile(STAMP) and time.time() - os.path.getmtime(STAMP) < DAY
    except OSError:
        fresh = False
    if fresh:
        return
    say("Refreshing the Grype vulnerability database (once a day)...")
    os.makedirs(os.path.dirname(STAMP), exist_ok=True)
    if subprocess.run([grype, "db", "update"], capture_output=True, env=env).returncode == 0:
        open(STAMP, "a").close()
        os.utime(STAMP)
    else:
        say("WARNING: DB refresh failed (offline?). Scanning with the existing database.")


def scan_deps(entries, work):
    deps = [(s, d) for s, d, _b in entries if DEP_RE.search(d)]
    if not deps:
        return True
    grype = tool("grype")
    if not grype:
        say("BLOCKED: Grype not found.")
        return False
    env = dict(os.environ, GRYPE_CHECK_FOR_APP_UPDATE="false", GRYPE_DB_AUTO_UPDATE="false", GRYPE_DB_VALIDATE_AGE="false")
    os.environ.update(env)
    refresh_db(grype, env)

    new_root, old_root = os.path.join(work, "deps-new"), os.path.join(work, "deps-old")
    os.makedirs(new_root)
    os.makedirs(old_root)
    has_head = subprocess.run(["git", "rev-parse", "--verify", "-q", "HEAD"], capture_output=True).returncode == 0
    for src, dst in deps:
        write(new_root, dst, git_bytes("show", f":{dst}"))
        if has_head:
            old = subprocess.run(["git", "show", f"HEAD:{src}"], capture_output=True)
            if old.returncode == 0:
                write(old_root, dst, old.stdout)  # dst path, so locations match
    try:
        new = grype_findings(grype, new_root)
        old = grype_findings(grype, old_root) if os.listdir(old_root) else {}
    except Exception as e:
        say(f"BLOCKED: Grype failed: {e}")
        return False

    introduced = [new[k] for k in sorted(new) if k not in old]
    existing = len([k for k in new if k in old])
    if existing:
        say(f"Note: {existing} existing high/critical finding(s) in these files were already in HEAD. They do not block this commit.")
    if not introduced:
        return True
    print(f"{'SEVERITY':9} {'PACKAGE':28} {'VERSION':14} {'FIXED IN':18} {'ID':22} FILE", file=sys.stderr)
    for sev, name, ver, fix, vid, loc in introduced:
        print(f"{sev:9} {name[:28]:28} {ver[:14]:14} {fix[:18]:18} {vid:22} {loc.lstrip('/')}", file=sys.stderr)
    say("BLOCKED: this commit adds high or critical vulnerabilities (above). Upgrade to a fixed version.")
    return False


def main():
    entries = staged_entries()
    if not entries:
        return 0
    git_dir = os.fsdecode(git_bytes("rev-parse", "--absolute-git-dir").strip())
    work = tempfile.mkdtemp(prefix="shiftleft-", dir=git_dir)
    try:
        ok_secrets = scan_secrets(entries, work)
        ok_deps = scan_deps(entries, work)
    finally:
        shutil.rmtree(work, ignore_errors=True)
    if ok_secrets and ok_deps:
        return 0
    say("Commit blocked.")
    return 1


if __name__ == "__main__":
    sys.exit(main())
