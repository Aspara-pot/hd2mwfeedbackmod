# 素材与接口维护笔记

[返回入口](README.md) · [当前资源索引](../../reference/resources.csv) · 历史来源（本地证据 `analysis/project-management/mw-deps-20261221-r01/origins.csv`）

## 从成品定位源文件

1. 先固定语言和管理器选项。用 language、layer、type_id、resource_id 查询当前资源表，区分同 ID 在不同档位和互斥层中的消费者。十六进制按文本保留。查不到逻辑名时保留完整 ID，不猜名字。
2. 查看 local_source。入口在 src/entry，对应风格在游戏内切换。查 src/modules 中的共享图、计数、外观、位图和构筑数据。assets 中是静态主段与 GPU 数据，修改前同时检查 companion、资源范围和依赖。名单命中不证明原始可编辑设计稿存在。
3. 以 [layout.json](../../layout.json) 为装配依据。历史 169 包是旧构建的上游，新工程不读取它。自由镜头曾按旧路径取用三个菜单脚本，解除 MW 依赖不能作为删除旧工具的依据。见旧引用报告（本地证据 `analysis/project-management/mw-deps-20261221-r01/README.md`）。

## 旧版素材的可迁移经验

- COD16 素材交接（本地证据 `analysis/hd2-kill-feedback-skill/cod16-hitmarkers-handoff.md`）记录了 2560×1080、60 fps 的原始 RGBA 视频和 48 kHz、16 位、双声道 PCM。58 段可见事件或组合共 2,162 帧。保留透明帧和原 PCM，以裁剪后 RGBA 逐帧回读。背景已合成的 MP4 仅供观看。
- 同一交接记录中，逐像素重甲反馈峰值 21,278 个矩形。旧方案从 640 缩至 320、每通道 16 级，合并横向等色段和纵向相同段，组合峰值 3,748，保护值 4,096。这个近似方案可作性能对照，不能宣称无损，更不能作为 MDL 位图的默认上限。
- 旧 r40 原生跳弹纹理属于独立资源。旧路径迁移导致 8 项哈希差异，还原旧根目录后均能匹配（本地证据 `analysis/project-management/mw-deps-20261221-r01/migration.csv`）。遇到同类差异先保留两份字节和两份哈希，在内存比对路径差异，不改写原证据。
- 旧音频来源（本地证据 `analysis/project-management/mw-deps-20261221-r01/historical-audio.csv`）保留 r23/r24 的 WAV 成员和 PCM。槽号可以被复用，比较时同时用语言、层、用途和内容哈希。旧素材有对应副本也不能证明采用了哪一个混音工程。

## 当前 MDL 入口定位

下表行号只指向 0.4.170 [英文 COD20.lua](../../src/entry/en/COD20.lua)。其他入口搜附近符号，不按行号机械修改。

|定位|责任|检查点|
|---|---|---|
|297–442、1156，player_kill_credited|统计余量、镜像和补判|先查任务与目标，再查剩余统计，个人计数无受害者 ID|
|3257、3863，onset_trim101、light_medium_head_assets|音频片段与选项|部分素材去前导静音。映射、上传和播放请求逐层对照|
|3269、6581，caption_duration|两种字幕生命周期|末行、重复合并、结束与淡出|
|4811、8520，shadow170|文字与落定分数|区别正文、辉光和投影，查 948/949、960|
|6303，head_marks|头部临时证据|按任务和实体检查命中、清理及过期|
|12063–12152，S.seen、S.pending|构筑、炮台、虫洞和虫卵|检查有效 ID、正阶段、明确外方、同目标补证及队列上限 256|
|12153 后，p.lookback|爆炸和冲突证据|delta 下界约 −100 ms，不能仅按距离认领。分别记录来源、玩家和冲突时序|

### 声音与图层

[音频索引](../../reference/audio.json)有 120 个位置、28 个不同 PCM 哈希。offset 以剥离头部的 Lua 字节为坐标，原稿改动后失效。reference/audio 是对照数据，改它不会触发重新嵌入。构筑槽 24 的标签为 optic unlocked.mp3，同名候选尚未确认来源。使用记录的编码长度、解码长度、SHA-256 和请求键验证。勿把预览短片段当作实战原声。

对于 [170 位图](../../tests/bitmapAudit170.py)，先用 NEUTRALIZED 定位拉丁字形，再查破坏、破壞、进攻者、進攻者和爆头。分别检查开启和关闭自定义时的矩形回退、阴影数量及图标采样。对照 [动画](../../tests/motion170.py) 的连续帧，静态截图不足以说明入场、落定和清理正确。
