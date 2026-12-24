# MW 开发导航

[当前进度](PROJECT_STATUS.md) · [按症状查找](docs/history/README.md) · [素材](docs/assets.md) · [版本谱系](docs/history/timeline.md) · [构建](README.md)

|问题|实现与检查入口|历史线索|
|---|---|---|
|爆头、断头、部件、重复声音|[四入口](src/entry/) · [爆头探针](tests/headshot.py) · [音频表](reference/audio.json)|M03–M07、M15|
|队友、统计乱序、构筑、SEAF|[事件](tests/events.py) · [回放](tests/replay.lua) · [Hub](tests/hub.py)|M01–M02、M08–M10、D04–D06、T27–T28|
|字幕、白块、Killchains|[绘制](src/modules/SharedArt60/) · [字幕](tests/caption_switch.lua) · [动画](tests/motion170.py)|M11–M14、R01|
|菜单、声音、性能|[菜单](src/modules/Appearance68/) · [性能边界](tests/perf_engine_boundary.lua)|M14–M19、T29–T30|
|打包、双语差异|[流水线](pipeline.py) · [包校验](package_checks.py) · [历史包哈希](docs/history/packages.csv)|M20、D10|

[故障编号 M、R、B](docs/history/troubleshooting.md) · [技术决策 D](docs/history/decisions.md) · [测试 T](docs/history/tests.md) · [实现位置](docs/history/engineering.md) · [调查模板](docs/history/issue-template.md)

## 读取与同步

在工程根目录运行 `python -I -B tools/context.py 爆头 M15`。默认检查 GitHub main，按同一提交读取状态与匹配资料。关键词按任一命中，支持编号。离线用 `--offline` 读本地 HEAD。历史 r02 的路径与行号仅用于定位，本地证据按 [来源表](docs/history/sources.csv) 追溯，原始报告和冷库未上传。

要改代码时先看 git status，干净且仅落后时可用 git pull --ff-only，再检查 Git LFS。更新交接页并按文件提交，复核 git show 后运行 `python -I -B tools/context.py --push`。仅在已授权时推送干净的 main，需本机 GitHub 写权限。分叉时先人工合并。同步不会发布新版。
