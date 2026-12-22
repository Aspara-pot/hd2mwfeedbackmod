4K GPU 数据通过 zlib 无损传输，使用 pipeline.py 进行构建时自动校验及还原。请勿直接提交解压副本。

# Private CI · 0.4.170

Uses code / research from HD2Runtime by SkyeShade
https://github.com/SkyeShade/HD2Runtime

此独立私有快照仅供云端演练。BUILD.json 的父包路径已缩短，交付哈希与本地正式版本不同。不得作为原版重新分发。仅以 v0.4.170-private.1 标签进行演练。当前只使用 MDL。

# MW 击杀反馈 · MDL

维护基线为 **v0.4.170**。使用 Windows x64、CPython 3.12.10、Lupa 2.8、Git 和 Git LFS。运行时只用 MDL，HD2Data 提供事件。旧 BSL 和 Runtime 不接入新工程。保留授权文件和历史来源记录。

## 第一次构建

用 Git LFS 检出完整仓库。在工作目录中执行以下 PowerShell 命令。游戏目录、下载原件和历史归档不能作为检出或输出位置。

```powershell
git lfs install --local
git lfs pull
py -3.12 -m venv .venv
$py = '.\.venv\Scripts\python.exe'
& $py -m pip install --only-binary=:all: -r requirements.txt
& $py -I -B pipeline.py doctor
& $py -I -B pipeline.py ci --id local001
```

doctor 检查锁定版本、构建输入和 LFS 内容。ci 从源码重建两包，检查结构、组合、Lua 编译与事件回放，要求双语哈希与锁定发布一致。无须联网运行构建，无须旧工程或游戏。每次构建选择未使用的编号。所有输出在检出目录下的 .mw/builds 与 .mw/audit，均排除在 Git 外。

## 一次更新

1. 从 main 建立 codex/mw-问题简述 分支，按 Issue 记录版本、MDL 和 Hub、触发顺序与预期。先固定复现用例。公共逻辑涉及 src/entry 下中英两套 COD20 和 Original 入口。
2. 修改后执行 `python -I -B pipeline.py dev --id dev001`。开发模式仍验证结构、双 VM、36 种安装组合及回放，产物沿用当前版本，仅限内部测试。检查 .mw/builds/dev001/all-*.json 和最终 PASS。已构建编号也可用 `python -I -B main.py test --id dev001 --development` 重测。
3. PR 写明反例、修复、预期不变项及未实测场景。对照 [发布流程](RELEASING.md) 更新版本锁，严格验证通过再合并。分析包内 BUILD.json 的历史路径仅用于来源追溯，工程不读取这些路径。
4. 变更日志见 [CHANGELOG](CHANGELOG.md)。旧工程结构说明见 [r02 快照](BASELINE-r02.md)，其中旧目录和构建命令仅供历史参考。

## 测试边界

每包 60 项、17 个资源层、37,402 个资源、16 个 Lua 载荷。2 语言 × 2 准星 × 2 VM × 2 风格，每组模拟正常、队友、重复、统计提前、迟到、缺失。逐项看击杀、XP、音频请求、Killchains 与字幕。另验命中、位移动效和位图。Hub 0.7.0 为离线夹具，不能证明游戏加载、真实归属、实际听感或 FPS。

## GitHub

先建空的私有仓库，复查素材权利、构建元数据内历史绝对路径、LFS 额度和 Actions 权限。首次推送前在本地完成 git lfs fsck 和全新检出回归。只推本仓库及确认的标签。工作流只读仓库，标签产物需人工检查才可作为 GitHub Release 附件。不要推送上级仓库、.mw、游戏文件或冷库。
