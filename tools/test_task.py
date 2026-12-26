"""Offline checks for task tracking. No GitHub requests or filesystem changes."""
import sys
import unittest
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import MagicMock, patch

sys.path.insert(0, str(Path(__file__).absolute().parent))
import task


class TaskChecks(unittest.TestCase):
    def test_preview_deletion(self):
        prefix = 'local PreviewAssets={'
        a = '[14]={length=3,duration=0.1,base64="AAAA"},'
        b = '[15]={length=3,duration=0.1,base64="BBBB"}'
        old, new = prefix+a+b+'}', prefix+b+'}'
        self.assertTrue(task.preview_deletion(old,new))
        self.assertFalse(task.preview_deletion(new,old))
        self.assertFalse(task.preview_deletion(old,new.replace('BBBB','CCCC')))
        self.assertFalse(task.preview_deletion(old,new+' extra'))
        self.assertFalse(task.preview_deletion('',''))

    def test_public_text(self):
        for unsafe in ("C:/example","@person","closes #30","line\nbreak"):
            with self.assertRaises(SystemExit):
                task.public(unsafe)

    def test_repeat_entry_preserves_following_text(self):
        data = b"# Status\n\nKeep this paragraph.\n"
        fake = MagicMock()
        def persist(buf):
            nonlocal data
            data = buf
        fake.check.return_value.open.return_value.__enter__.return_value.write.side_effect = persist
        fake.read.side_effect = lambda path: data
        with patch.object(task,"g",fake):
            for text in ("before","after"):
                task.record("PROJECT_STATUS.md", "Issue 5", text)
        self.assertEqual(data.count(b"## Issue 5"),1)
        self.assertIn(b"after", data)
        self.assertIn(b"Keep this paragraph.",data)

    def test_close_only_for_verified_push(self):
        for scenario in ("failed","skipped","diverged","closed","success"):
            with self.subTest(scenario=scenario):
                self.simulate(scenario)

    def simulate(self, scenario):
        closed = []
        def api(path, method="GET", **fields):
            if method=="PATCH":
                closed.append(path)
                return dict(state="closed",html_url="mock")
            if "/runs?" in path:
                run = dict(id=3,head_sha="ours",head_branch="main",event="push",
                           status="completed",conclusion="success",html_url="mock")
                old = dict(run,head_sha="other")
                if scenario=="failed":
                    run["conclusion"]="failure"
                return dict(workflow_runs=[old,run])
            step = dict(name="Run development regression tests",
                        conclusion="skipped" if scenario=="skipped" else "success")
            return dict(jobs=[dict(name="test",conclusion="success",steps=[step])])
        issue = dict(state="closed" if scenario=="closed" else "open",html_url="mock")
        with patch.multiple(task,api=api,issue_info=lambda n:(issue,"base"),
                            check_chain=lambda *args:None,head=lambda:"ours",clean=lambda:None,
                            remote=lambda:"changed" if scenario=="diverged" else "ours",
                            git=lambda *args:"base",comment=lambda *args:None), patch("builtins.print"):
            if scenario in ("closed","success"):
                task.resume(SimpleNamespace(num=5))
            else:
                with self.assertRaises(SystemExit):
                    task.resume(SimpleNamespace(num=5))
        self.assertEqual(closed,["/issues/5"] if scenario=="success" else [])


if __name__=="__main__":
    unittest.main()
