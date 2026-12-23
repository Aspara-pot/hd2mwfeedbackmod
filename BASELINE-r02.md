# MW 击杀反馈 · MDL 独立主工程

维护目录为 work/mw-mdl-main/r02。目标版本 0.4.170，构建编号 mdl170r02。r01 是首次提取与对照工作副本。r02 可以单独工作，保留原始 ZIP 和历史审计便于追溯。

## 构建与验证

在本目录使用 Windows PowerShell。已核查的环境为 64 位 CPython 3.12.10 和 Lupa 2.8，使用标准库 zipfile 及随 Python 提供的 zlib。-I 禁用用户级包和 PYTHONPATH，-B 禁止字节码缓存。不要使用 -O。构建过程无需网络、游戏目录、BSL、旧 Runtime 或其他项目的 ZIP。工程路径按项目安全规则固定在 D:\ChatGPT\HD2_modtest\work\mw-mdl-main 的 r 开头修订目录。迁往其他项目需先适配 guard.py。

```powershell
python -I -B main.py all --id local001
python -I -B main.py verify --id local001
python -I -B main.py test --id local001
```

- all 创建新构建，重读产物，跑完整离线回放。build 省略行为回放。每次构建换用新编号，建议使用 local002 等。已存在的目录会拒绝写入，失败的中间产物保留待查。
- verify 和 test 使用已有编号。两者都要核对构建输入、包结构和 SHA-256，test 另跑回放。报告文件使用独立后缀。查找结果时确认最后输出 PASS 及相应 JSON，不能单凭目录存在判定通过。
- 目录 work/mw-mdl-main/builds/<编号> 存放两个 ZIP、输入哈希与验收记录。audit/mw-mdl-main/changes.jsonl 追加审计。Python 文件访问钩子限制构建进程对项目旧路径的读取，不是操作系统沙箱。
- 默认严格模式锁定 0.4.170 内容。先在获准的新工作修订中按仓库审计规则复制源码，改动后使用 `python -I -B main.py all --id dev001 --development`。开发模式取消原版哈希相等要求，仍检查结构、Lua 双 VM、安装组合和原回放预期。该模式仍沿用 170 文件名、元数据和资源布局，只能用于内部测试。改版发布须另行更新版本、布局、元数据及验收基线，不可将开发产物当作原版发出。

## 维护入口

|路径|用途|
|---|---|
|src/entry/en、src/entry/zh-CN|各有 COD20.lua、Original.lua，分别对应自定义和原生准星。MW2019 与 MW2023 是两种运行时风格。改公共逻辑前同时检查四份文件|
|src/modules|14 个按层组织的 Lua 模块。包括共享图像、计数器、连杀、外观、三档位图与爆头数据、两套构筑图标静态数据|
|assets|15 组非 Lua 资源档及 GPU 伴随文件，保留主段与 GPU 字节。由已验证的 hd2_archive.py 分层读写。禁止按猜测的偏移修改|
|package、zh-CN/package|共同文档、图标、英文元数据及中文差异文件。实际使用路径由 layout.json 逐项指定|
|layout.json、baseline.json|两包的成员顺序、时间、属性、路径、资源层和哈希。历史 BUILD.json 的父路径只是原样交付内容，构建器不读取父包|
|reference/resources.csv|按语言、资源层、类型 ID 和资源 ID 定位源码。用文本模式导入十六进制 ID。与原始 170 对应，开发后不会自动更新|
|reference/audio.json、reference/audio|120 个嵌入位置对应 28 段去重 PCM，包含预览、共享和构筑音效。偏移以提取后 Lua 正文字节为单位，从零开始。构建读取 Lua 内的原始编码，编辑参考 PCM 不会自动改包|
|tests|从原项目裁剪的离线测试、Hub 0.7.0 夹具、位图与动画期望值。无旧包读取、导入时旧工程构建或游戏部署|
|guard.py、main.py、package_checks.py、hd2_archive.py|路径和审计、构建调度、独立结构检查、原工程归档读写工具|
|offline.py、tools.lock.json|回放入口和测试工具哈希，修改测试需另行审查基线|

## 验收范围

- 每包 60 个 ZIP 成员，17 个资源层，37,402 条资源记录，其中 16 个 Lua 载荷。所有资源从本地素材和源码重组。每个主档与 GPU、stream 一起重读，检查资源键、范围、重叠、对齐、Lua 头和字节一致性。所有 Lua 在 Lua 5.1 与 LuaJIT 2.1 编译。
- 语言各 36 种管理器组合，覆盖准星、计数器、分辨率和构筑标志的静态依赖。字体预设可选。运行前置为 MDL，事件由 HD2Data 提供。保留历史 HD2Runtime 授权文件和来源注释。
- 2 语言 × 2 准星 × 2 VM × 2 风格。每组模拟正常、队友、重复、统计迟到 380 ms、缺少统计及统计早到 380 ms。观测顺序为击杀增量、XP、模拟音频请求数、Killchains 数、字幕标签数。另核对命中音频请求和自定义准星命中计数。
- 复用 170 的动态阴影与位图回放，三档分辨率、两套构筑、默认与自定义外观。比较历史 JSON 中的 rows，避免读取带旧绝对路径的包清单。离线测试只覆盖所列情形，不能验证玩家实际听感、FPS、游戏加载和当前 MDL 版本兼容性。
- 当前可恢复到发布资源级。部分图形没有原始分层设计稿，音频是嵌入数据而非混音工程。尚未重构四份入口中的重复逻辑。
