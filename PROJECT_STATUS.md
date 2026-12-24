# MW 开发交接

## 开发记录 #4

[任务 #4](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/4) · 0.4.173 修复击杀列表计数字符和间距

后续与验证边界　离线验证绘制参数，待实机核对原生字体显示。未复测性能，未正式发布。

构建结果见任务页。

<!-- end 开发记录 #4 -->

## 开发记录 #3

[任务 #3](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/3) · 0.4.172 增加原生字体个人击杀列表、合并动画及局外滚动预览

后续与验证边界　沙丘与秃鹫的新实体哈希待可靠数据，未匹配图标留空。待实机验证字体、昵称、归因及原生绘制开销。开发提交未发布正式版。

构建结果见任务页。

<!-- end 开发记录 #3 -->

## 开发记录 #2

[任务 #2](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/2) · 0.4.171 修复断头击杀结算、COD16 坏和壞的阴影，补全音效关闭选项

后续与验证边界　待实机确认 MDL 的断头事件、字幕与声音。离线使用 Hub 0.7.0 夹具。未发布或部署。

构建结果见任务页。

<!-- end 开发记录 #2 -->

## 开发记录 #1

[任务 #1](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/1) · 接入任务登记、经验记录、验证后推送和云端结果回写

后续与验证边界　本轮只调整开发流程。未进行实机测试，正式发布须单独确认。

构建结果见任务页。

<!-- end 开发记录 #1 -->

当前正式版 [0.4.170](https://github.com/Aspara-pot/hd2mwfeedbackmod/releases/tag/v0.4.170) · MDL · 双语 ZIP 的 SHA-256 见 [release.json](release.json)。main 可含后续资料更新，复现正式包以标签为准。

已完成源码、素材、历史知识与同步入口整理。[发布构建](https://github.com/Aspara-pot/hd2mwfeedbackmod/actions/runs/51251315680) 已通过，96 组离线事件回放使用 Hub 0.7.0 夹具。未验证实机音频、联网归属和 FPS。未改玩法。

## 下一次开发

优先处理用户指定的问题。没有新故障时，建议按[用例](docs/history/cases.csv)补 T27 混合队友归属和 T28 乱序爆炸回放。T29 静音接管和 T30 服务替换需要实机证据。四项均待验证。

注意 165 的父包是 157。查 158–164 的 SEAF 或归属修复时，先核对 170 当前入口，再用反例复测。

每轮更新此页的目标版本、已改文件、测试结果、未证实事项与下一步。可复用的新结论写入 docs 并在 [导航](INDEX.md) 添加链接，保留历史快照。
