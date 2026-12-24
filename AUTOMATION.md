# 日常开发

在主工程根目录用 Python 3.12.10、Git LFS 和已登录的 GitHub CLI 运行。由 Codex 在开发任务中执行。普通保存、只读咨询和离线试验不会自动上传。

1. 从干净且同步的 main 开始。运行 `python -I -B tools/task.py start "标题" "公开需求摘要" 爆头 M15`，记录返回的 Issue 编号。相同基线、标题与需求可复用已有任务。
2. 读进度和关键词结果，按需要修改源码与测试。逐文件检查 git diff 和新增文件。不得带入玩家日志、密钥、原始对话或不相关改动。
3. 运行 `python -I -B tools/task.py finish 1 --summary "已做的修改" --lesson "原因、反例与验证办法" --next "未验证事项或下一步" --files tests/events.py`。示例编号与文件名换成本次实际值。仅列已复核的相对文件路径。三个记录文件自动纳入。
4. 工具更新交接、日志和[开发经验](docs/lessons.md)，本地通过后提交并推送 main。MW dev 提交在本地和云端跑开发回归。加 --locked 可要求双语包与版本锁完全一致。云端同一提交的 test 作业成功才关闭 Issue。正式发布另行决定。
5. 本地测试失败时保留修改与暂存区，修正后重跑 finish。提交后断线可运行 `python -I -B tools/task.py resume 1`。云端代码错误也可在同一任务修复后重新 finish。回执在 .mw/tasks，续接需原工作副本。远端变动时先检查差异，工具不会强推。

云端失败时，已推送的开发提交仍在 main。正式版本以 Releases 为准。脚本只作有限的敏感信息检查，摘要和经验由开发者或 Codex 根据实际证据撰写。
