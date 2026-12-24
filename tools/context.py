"""Read the MW notebook at a single commit, or explicitly push reviewed main."""
import argparse
import json
import re
import subprocess
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).absolute().parents[1]
REPO = "Aspara-pot/hd2mwfeedbackmod"
URL = "https://github.com/" + REPO + ".git"
sys.stdout.reconfigure(encoding="utf-8")
parser = argparse.ArgumentParser()
mode = parser.add_mutually_exclusive_group()
mode.add_argument("--offline", action="store_true")
mode.add_argument("--push", action="store_true")
parser.add_argument("terms", nargs="*")
args = parser.parse_args()

def git(*argv):
    return subprocess.check_output(["git", "--no-optional-locks", *argv],
                                   cwd=ROOT, encoding="utf-8", timeout=600).strip()

def remote():
    sha = git("ls-remote", "--exit-code", URL, "refs/heads/main").split()[0]
    if not re.fullmatch("[0-9a-f]{40}", sha):
        raise SystemExit("Unexpected main reference")
    return sha

local = git("rev-parse", "HEAD")
if args.push:
    if args.terms or git("branch", "--show-current") != "main" or git("status", "--porcelain"):
        raise SystemExit("Push requires clean main without search terms")
    if not __debug__ or not sys.flags.isolated or not sys.dont_write_bytecode:
        raise SystemExit("Run python -I -B tools/context.py --push")
    sys.path.insert(0, str(ROOT))
    import guard
    guard.check(ROOT)
    if Path(git("rev-parse", "--show-toplevel")) != ROOT or git("rev-parse", "--absolute-git-dir").replace(chr(92), "/") != (ROOT/".git").as_posix():
        raise SystemExit("Unexpected checkout")
    for path in (ROOT/".git").rglob("*"):
        guard.check(path)
    if git("remote", "get-url", "--push", "--all", "origin") != URL or git("remote", "get-url", "origin") != URL:
        raise SystemExit("Unexpected origin")
    base = remote()
    if git("merge-base", base, local) != base:
        raise SystemExit("Remote changed. Review first.")
    git("-c", "push.followTags=false", "push", "origin", local + ":refs/heads/main")
    if remote() != local:
        raise SystemExit("Check remote main")
    print("Synced", local)
    sys.exit()

sha = local if args.offline else remote()
print("HEAD" if args.offline else "GitHub main", sha, "local", local)
def read(name):
    if args.offline or local == sha:
        return git("show", sha + ":" + name)
    url = f"https://raw.githubusercontent.com/{REPO}/{sha}/{name}"
    with urllib.request.urlopen(url, timeout=25) as reply:
        return reply.read().decode("utf-8-sig")

print(read("PROJECT_STATUS.md"))
print(read("INDEX.md"))
if args.terms:
    data = json.loads(read("docs/history/catalog.json"))
    for group in ["cards", "decisions", "tests"]:
        for fields in data[group]:
            line = " | ".join(map(str, fields))
            if any(term.casefold() in line.casefold() for term in args.terms):
                print(line)

    for entry in read("docs/lessons.md").split("\n## ")[1:]:
        if any(term.casefold() in entry.casefold() for term in args.terms):
            print(entry.strip())
