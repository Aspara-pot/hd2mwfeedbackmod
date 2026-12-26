"""Run from the MW checkout root with python -I -B tools/task.py."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time
import uuid

if not (__debug__ and sys.flags.isolated and sys.dont_write_bytecode):
    raise SystemExit("Use python -I -B tools/task.py")
sys.stdout.reconfigure(encoding="utf-8")
ROOT = Path.cwd()
sys.path.insert(0, str(ROOT))
import guard as g

REPO = "Aspara-pot/hd2mwfeedbackmod"
URL = "https://github.com/" + REPO
NOTES = ("CHANGELOG.md", "PROJECT_STATUS.md", "docs/lessons.md")
ENV = dict(os.environ, GH_NO_UPDATE_NOTIFIER="1", GH_NO_TELEMETRY="1",
           GH_PROMPT_DISABLED="1", GIT_TERMINAL_PROMPT="0", GIT_OPTIONAL_LOCKS="0")
GH = shutil.which("gh")
if ROOT.name == "cloud-packed" and (ROOT.parent/"gh.exe").is_file():
    GH = str(ROOT.parent/"gh.exe")
    ENV["GH_CONFIG_DIR"] = str(ROOT.parent/"config")

def need(ok, reason):
    if not ok:
        raise SystemExit(reason)

def git(*args):
    return subprocess.check_output(["git", "--no-optional-locks", "-c", "core.fsmonitor=false",
        *args], env=ENV, encoding="utf8", timeout=1200).rstrip("\r\n")

def api(path, method="GET", **fields):
    data = json.dumps(fields).encode() if fields else None
    cmd = [GH, "api", "--hostname", "github.com", "repos/"+REPO+path, "-X", method]
    return json.loads(subprocess.check_output(cmd + (["--input","-"] if data else []),
                                             input=data, env=ENV, timeout=60))

def head():
    return git("rev-parse", "HEAD")

def remote():
    return git("ls-remote", "--exit-code", "origin", "refs/heads/main").split()[0]

def clean():
    need(not git("status","--porcelain","-uall"), "Review existing changes first")

def check():
    need(GH, "GitHub CLI required")
    g.check(ROOT)
    g.BUILD="task-"+uuid.uuid4().hex
    g.TOOL=dict(name="tools/task.py",command_or_action="MW development log and test receipts")
    need(Path(git("rev-parse","--show-toplevel")) == ROOT == g.ROOT and
         Path(git("rev-parse","--absolute-git-dir")) == ROOT/".git", "Wrong checkout")
    need(git("branch","--show-current") == "main", "Use main")
    for flags in ([], ["--push"]):
        need(git("remote","get-url",*flags,"--all","origin") == URL+".git", "Wrong origin")
    for p in (ROOT/".git").rglob("*"):
        g.check(p)
    need(api("")["id"] == 1506403597, "Wrong repository")

def public(text):
    need(text.strip() and len(text) <= 1200 and not re.search(
        r"(?i)[\r\n]|[a-z]:[\\/]|/users/|github_pat_|gh[pousr]_[\w]{20,}|private key|"
        r"authorization:|password\s*=|@|\b(?:fix(?:es|ed)?|clos(?:e|es|ed)|resolv(?:e|es|ed))\s+#", text),
        "Use a short, reviewed public summary")
    return text.strip()

def start(a):
    title, goal = public(a.title), public(a.goal)
    need(len(title) < 180, "Title too long")
    clean()
    base = remote()
    need(head() == base, "Check remote changes before starting")
    marker = "<!-- mw-task "+base+" -->"
    found = [i for i in api("/issues?state=open&per_page=100")
             if "pull_request" not in i and i["title"] == title]
    if found:
        need(len(found)==1 and marker in (found[0]["body"] or "") and
             goal in found[0]["body"], "Review existing issue before starting")
        issue = found[0]
    else:
        issue = api("/issues","POST", title=title,
                    body=f"{goal}\n\n基于 main 的 `{base}`。完成条件为本地验证和同一提交的云端测试通过。\n\n{marker}")
    print(issue["html_url"], flush=True)
    subprocess.run([sys.executable,"-I","-B","tools/context.py",*a.terms],check=True,env=ENV)

def issue_info(num):
    need(num > 0, "Invalid issue")
    issue = api(f"/issues/{num}")
    match = re.search(r"<!-- mw-task ([a-f0-9]{40}) -->", issue["body"] or "")
    need("pull_request" not in issue and match and issue["user"]["login"]=="Aspara-pot",
         "Not a tracked MW issue")
    return issue, match[1]

def comment(num, body):
    path = f"/issues/{num}/comments"
    if not any(c["body"]==body for c in api(path+"?per_page=100")):
        api(path, "POST", body=body)

def changes():
    listing = git("diff","--name-only","-z","HEAD") + git("ls-files","--others","--exclude-standard","-z")
    return set(listing.split("\0")) - {""}

def preview_deletion(old, new):
    """Only an entire PCM table entry may disappear. All other bytes must match."""
    if not (old.startswith('local PreviewAssets={') and new.startswith('local PreviewAssets={')):
        return False
    pos = next((i for i,(x,y) in enumerate(zip(old,new)) if x!=y),len(new))
    start = old.rfind('[',0,pos+1)
    if start < 0 or old[start-1] not in '{,':
        return False
    entry = re.compile(r'\[\d+\]=\{length=\d+,duration=[0-9.]+,base64="[a-zA-Z0-9+/=]+"\},').match(old,start)
    return bool(entry and new == old[:start]+old[entry.end():])

def review(paths):
    for n in paths:
        need(re.fullmatch(r"[\w./-]+",n) and not n.startswith(("-", "/")) and
             not set(n.lower().split("/")) & {".git",".mw",".venv","..",".env","config","credentials"}
             and not n.lower().endswith((".pem",".key",".log",".zip",".pfx",".env",".ini",".exe")),
             "Unsafe path "+n)
        need(g.check(ROOT/n).is_file(), "Missing file or deletion: "+n)
    diff = git("diff","--no-ext-diff","--cached","--unified=0","HEAD")
    removed = ''
    for line in diff.splitlines():
        if line.startswith(("@@", "diff --git ")):
            removed = ''
        if line.startswith("-local PreviewAssets={"):
            removed = line[1:]
        if line.startswith("+") and re.search(
            r"(?i)github_pat_[\w]{16,}|gh[pousr]_[\w]{30,}|-----BEGIN [A-Z ]*PRIVATE KEY|"
            r"[a-z]:[\\/]users[\\/]|authorization:\s*bearer\s+\S+|AKIA[A-Z0-9]{16}",line):
            if preview_deletion(removed,line[1:]):
                removed = ''
                continue
            raise SystemExit("Review possible sensitive data before upload")

def record(path, label, text):
    p = g.check(ROOT/path)
    old = g.read(p)
    marker = "## "+label+"\n"
    end = "<!-- end "+label+" -->"
    value = marker+"\n"+text+"\n\n"+end+"\n\n"
    title, sep, rest = old.decode().partition("\n")
    need(sep and title.startswith("# "), "Invalid document "+path)
    if marker in rest:
        need(rest.count(marker)==1 and rest.count(end)==1, "Review existing record "+path)
        start = rest.index(marker)
        stop = rest.index(end,start)+len(end)
        rest = rest[:start]+rest[stop:]
    new = (title+"\n\n"+value+rest.lstrip("\n")).encode()
    if old != new:
        g.save(g.W/"tasks"/uuid.uuid4().hex/path, old)
        with g.check(p).open("wb") as f:
            f.write(new)
        need(g.read(p)==new,"Readback failed")

def finish(a):
    issue, base = issue_info(a.num)
    need(issue["state"]=="open" and head()==remote(), "Review baseline or resume existing commit")
    if head()!=base:
        check_chain(a.num,base)
        base=head()
    summary, lesson, follow = map(public, (a.summary,a.lesson,a.next))
    paths = set(a.files) | set(NOTES)
    need(not changes()-paths, "Unreviewed changes: "+str(changes()-paths))
    review(paths)
    subprocess.run([sys.executable,"-I","-B","tools/test_task.py"],check=True,env=ENV)
    label = "开发记录 #"+str(a.num)
    link = f"[任务 #{a.num}]({URL}/issues/{a.num})"
    record(NOTES[0],label,link+" · "+summary)
    record(NOTES[1],label,f"{link} · {summary}\n\n后续与验证边界　{follow}\n\n构建结果见任务页。")
    record(NOTES[2],label,link+" · "+lesson)
    git("--literal-pathspecs","add","--",*sorted(paths))
    review(paths)
    tree = git("write-tree")
    need(tree != git("rev-parse","HEAD^{tree}"),"Nothing to commit")
    ident = "task"+str(a.num)+"_"+uuid.uuid4().hex[:10]
    mode = "ci" if a.locked else "dev"
    print("Testing",mode,ident,flush=True)
    test = subprocess.run([sys.executable,"-I","-B","pipeline.py",mode,"--id",ident],env=ENV)
    if test.returncode:
        comment(a.num, "本地构建或回放未通过，未推送。保留任务继续排查。")
        raise SystemExit(test.returncode)
    need(not git("diff","--name-only") and changes() <= paths and tree==git("write-tree")
         and base==head()==remote(), "Changes during tests. Review and retry.")
    g.save(g.W/"tasks"/(ident+".json"),g.encode(dict(base=base,tree=tree,issue=a.num)))
    message = f"MW {mode} #{a.num} {summary}"
    git("-c","user.name=MW Project Automation","-c","user.email=mw-build@local.invalid",
        "commit","-m",message,"-m","MW-Test: "+ident)
    need(git("rev-parse","HEAD^{tree}")==tree,"Unexpected commit")
    resume(a)

def check_chain(num, base):
    current = head()
    while current != base:
        message = git("log","-1","--format=%B",current)
        receipt = re.search(r"^MW-Test: (task"+str(num)+r"_[0-9a-f]{10})$",message,re.M)
        need(receipt and re.match(r"^MW (dev|ci) #"+str(num)+" ",message), "Unrelated commit")
        record = json.loads(g.read(g.W/"tasks"/(receipt[1]+".json")))
        parent = git("rev-parse",current+"^")
        need(record == dict(base=parent,tree=git("rev-parse",current+"^{tree}"),issue=num),
             "Commit does not match locally tested files")
        current = parent

def resume(a):
    issue, base = issue_info(a.num)
    sha = head()
    need(sha!=base,"No tested commit yet")
    check_chain(a.num,base)
    if issue["state"]=="closed":
        print("Already closed",issue["html_url"])
        return
    clean()
    if remote()==git("rev-parse","HEAD^"):
        env = dict(ENV,GIT_CONFIG_COUNT="2",GIT_CONFIG_KEY_0="credential.helper",GIT_CONFIG_VALUE_0="",
                   GIT_CONFIG_KEY_1="credential.helper",
                   GIT_CONFIG_VALUE_1="!"+ '"'+Path(GH).as_posix()+'" auth git-credential')
        subprocess.run(["git","-c","push.followTags=false","push","origin",sha+":refs/heads/main"],
                       env=env,check=True,timeout=1800)
    need(remote()==sha,"Remote diverged")
    ref = f"[{sha[:10]}]({URL}/commit/{sha})"
    comment(a.num,ref+" 已通过本地双语构建与 96 组离线事件回放，等待云端结果。")
    print("Pushed",sha,flush=True)
    deadline = time.monotonic()+3600
    while time.monotonic()<deadline:
        runs = api("/actions/workflows/mdl.yml/runs?event=push&branch=main&head_sha="+sha)
        run = next((r for r in runs["workflow_runs"] if r["head_sha"]==sha and
                    r["head_branch"]=="main" and r["event"]=="push"),None)
        if run and run["status"]=="completed":
            link = "[云端构建]("+run["html_url"]+")"
            if run["conclusion"]!="success":
                comment(a.num,ref+" 的"+link+"未通过，保留任务继续排查。")
                raise SystemExit("CI did not pass")
            jobs = api("/actions/runs/"+str(run["id"])+"/jobs")["jobs"]
            need(any(j["name"]=="test" and j["conclusion"]=="success" and
                     any(step["name"] in ("Run development regression tests","Verify locked build")
                         and step["conclusion"]=="success" for step in j["steps"]) for j in jobs),
                 "Missing successful test job")
            need(remote()==sha, "main advanced. Review before closing.")
            comment(a.num,ref+" 的"+link+"通过。已记录变更与开发经验。未发布正式版，实机表现需另验。")
            closed = api(f"/issues/{a.num}","PATCH",state="closed",state_reason="completed")
            need(closed["state"]=="closed","Check issue state")
            print("PASS",run["html_url"],closed["html_url"])
            return
        time.sleep(20)
    raise SystemExit("CI timeout. Run resume again.")

def main():
    parser = argparse.ArgumentParser()
    modes = parser.add_subparsers(required=True)
    p = modes.add_parser("start")
    p.add_argument("title")
    p.add_argument("goal")
    p.add_argument("terms",nargs="*")
    p.set_defaults(action=start)
    p = modes.add_parser("finish")
    p.add_argument("num",type=int)
    for name in ["summary","lesson","next"]:
        p.add_argument("--"+name,required=True)
    p.add_argument("--locked",action="store_true")
    p.add_argument("--files",nargs="+",required=True)
    p.set_defaults(action=finish)
    p = modes.add_parser("resume")
    p.add_argument("num",type=int)
    p.set_defaults(action=resume)
    args = parser.parse_args()
    check()
    args.action(args)

if __name__=="__main__":
    main()
