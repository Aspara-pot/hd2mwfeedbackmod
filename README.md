# MW 击杀反馈 · MDL

[下载正式版 / Releases](https://github.com/Aspara-pot/hd2mwfeedbackmod/releases/latest) · [构建状态](https://github.com/Aspara-pot/hd2mwfeedbackmod/actions)

MW2019 和 MW2023 双风格击杀反馈。下载时选择 en 或 zh-CN 中的一份 ZIP。开发者请用 Git LFS 克隆，运行 pipeline.py 时自动解压并校验 4K 素材。

Uses code / research from HD2Runtime by SkyeShade https://github.com/SkyeShade/HD2Runtime · [许可](package/LICENSE-HD2Runtime.txt)

维护基线为 **v0.4.170**。使用 Windows x64、CPython 3.12.10、Lupa 2.8、Git 和 Git LFS。运行时只用 MDL，HD2Data 提供事件。旧 BSL 和 Runtime 不接入新工程。保留授权文件和历史来源记录。

[开发导航](INDEX.md) · [当前进度](PROJECT_STATUS.md) · [故障知识库](docs/history/README.md)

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

按[日常开发](AUTOMATION.md)创建任务、测试并同步。公共逻辑要核对中英文 COD20 和 Original 四入口。日常提交不发布正式版。正式发布见 [发布流程](RELEASING.md)。[更新记录](CHANGELOG.md) · [历史结构](BASELINE-r02.md)

## 测试边界

每包 60 项、17 个资源层、37,402 个资源、16 个 Lua 载荷。2 语言 × 2 准星 × 2 VM × 2 风格，每组模拟正常、队友、重复、统计提前、迟到、缺失。逐项看击杀、XP、音频请求、Killchains 与字幕。另验命中、位移动效和位图。Hub 0.7.0 为离线夹具，不能证明游戏加载、真实归属、实际听感或 FPS。

## 发布

正式版本标签通过验证后，由独立作业生成发布草稿。人工复核哈希后发布。0.4.170 保留旧文档中的历史路径以复现原始 ZIP，无须该路径。第三方素材及代码遵循各自授权。
