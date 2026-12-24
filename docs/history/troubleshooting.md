# MW 故障手册

[入口](README.md) · [测试用例](tests.md) · [决策](decisions.md)

除明确标为本次复跑的用例，以下均为历史证据或源码判读。按完整版本选用，不能把旧结论自动套到 170。

## R01　白色大块、文字乱色或准星闪烁

**旧 Runtime · r37–r39**

用户截图提示异常。离线让 Color 和 Vector2 在帧末失效并复用内存槽，旧缓存复现错误。

**排查与处理**　跨帧只留标量、遮罩、布局和句柄。颜色与向量在绘制帧重建。空闲后重新进入也要清缓存。

**验证方法**　同时绘制 XP 与命中标记 120 帧，插入空闲、重启和 165 Hz 限频。对比颜色和尺寸逐帧数值。r38 的 140 项属于旧环境。

关联用例　T10

依据　frame-lifetime-tests.json（本地证据 `analysis/cod16-kill-feedback-mod/r38-frame-lifetime-fix/frame-lifetime-tests.json`） · cod16-hitmarkers-handoff.md（本地证据 `analysis/hd2-kill-feedback-skill/cod16-hitmarkers-handoff.md`） · runtime-render.md（本地证据 `skills/hd2-kill-feedback/references/runtime-render.md`）

## R02　换了跳弹图标却没有新事件

**旧 Runtime · r39–r40**

r40 对比 r39 仅版本标签变化，新增独立静态纹理及管理器选项。

**排查与处理**　先查资源 30b2bcb6cfe3bbc6 / cd4238c6a0c69e32 和选项覆盖。保留逻辑路径未知的标记，不在 MDL 中凭图标增加事件。

**验证方法**　分开核查静态替换、原图隐藏、重启语义和脚本开关。旧包四组合不能替代 170 的 36 组合。

关联用例　见本条验证方法

依据　ricochet-texture.json（本地证据 `analysis/cod16-kill-feedback-mod/r40-ricochet-icon/ricochet-texture.json`） · cod16-hitmarkers-handoff.md（本地证据 `analysis/hd2-kill-feedback-skill/cod16-hitmarkers-handoff.md`） · adaptation-release.md（本地证据 `skills/hd2-kill-feedback/references/adaptation-release.md`）

## R03　菜单正常，进入任务无反馈

**旧 Runtime · r40**

旧版经 CowboyBingusModLoader、_G.update 和 mods/skyeshade/hd2runtime 接收六类事件。菜单预览可绕过实际事件源。

**排查与处理**　旧档检查单例、订阅、作用域和停止清理。迁移时只保留责任划分，改查 MDL 的 HD2Data、任务 epoch、回调与设置应用。

**验证方法**　预览和 Hub 输入各触发一次。切换任务、停止、重启，旧回调不得再写状态。

关联用例　见本条验证方法

依据　runtime-render.md（本地证据 `skills/hd2-kill-feedback/references/runtime-render.md`） · catalog-lifecycle-validation.json（本地证据 `analysis/cod20-r91-mdl3-20261031/r16/catalog-lifecycle-validation.json`） · [COD20.lua](../../src/entry/en/COD20.lua)

## R04　旧音频注释与实测并发不符

**旧 Runtime · r32–r40**

早期试过取消上限。r40 实际为 80 ms 波次、默认 8、可调 8–30。旧注释仍称无限制。

**排查与处理**　以发布计划选择模块，核查 sound_cap 生效分支。禁止把旧上限直接带进 MDL 音频服务。

**验证方法**　旧版检查波次内超过上限、连续波次及队列耗尽。新版分开记录上传、请求与播放服务返回值。

关联用例　见本条验证方法

依据　SKILL.md（本地证据 `skills/hd2-kill-feedback/SKILL.md`） · runtime-render.md（本地证据 `skills/hd2-kill-feedback/references/runtime-render.md`）

## R05　Lua 能编译却没有实战输入

**旧 Runtime · r92 迁移调查**

当时的游戏构建 25988413 已变更入口。旧插件本身已经是明文，兼容报告仅称部分恢复。

**排查与处理**　分开检查解释器、宿主入口、事件源和渲染服务。当前维护从 MDL 主工程开始，旧过渡加载器只作历史记录。

**验证方法**　编译、模块发现、收到有效事件、回调无错误、画面与声音逐层核对。

关联用例　见本条验证方法

依据　compatibility.md（本地证据 `analysis/cod20-kill-feedback-mod/r92-lua51-recovery/compatibility.md`） · [README.md](../../README.md)

## B01　以为在测试新版，实际仍运行旧探针

**旧 BSL · r05–r07**

历史诊断中探针 ZIP、缓存两个 patch 和启动日志均指向 BSL1 r05，无法据此否定 BSL2。

**排查与处理**　工单绑定完整包名、语言、SHA-256、探针状态和启动修订。存在矛盾先暂停归因。

**验证方法**　新旧包使用不同身份记录，确认日志时间对应同一轮。不要把历史缓存路径视作当前状态。

关联用例　见本条验证方法

依据　active-package-diagnosis.md（本地证据 `analysis/mw2019-2023-bsl-20261114/r07/active-package-diagnosis.md`）

## B02　GUI 创建成功但完全不可见

**旧 BSL · r05 → r10**

对照中两版都创建了 1 个 GUI，旧版目标世界未渲染，可见数 0，r10 目标世界被渲染，可见数 1。

**排查与处理**　保留世界选择这个测试维度。新版用 tests/scenario.py 分别查仅主世界和混合世界，禁止复用 BSL 服务代码。

**验证方法**　记录目标世界、创建数、可见数、替换后旧句柄的清理。离线可见计数不能证明实机合成结果。

关联用例　T11

依据　visible-world-regression.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/visible-world-regression.json`） · [scenario.py](../../tests/scenario.py)

## B03　菜单重复注册或切换服务后失效

**旧 BSL · BSL4 → BSL5**

r10 的路由测试涉及发现重试、服务替换、清理重试和公共应用入口。菜单与显示模块延用旧服务。

**排查与处理**　保留一个设置所有者和清理策略。MDL 下跟踪 ModOptionsMenu 的实际实例和回调归属，不恢复旧并行菜单。

**验证方法**　依次模拟服务缺失、就绪、替换、停止，检查旧回调失效、重复项和滑杆设置。

关联用例　T12

依据　mom-router-validation.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/mom-router-validation.json`） · bsl-service-preservation.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/bsl-service-preservation.json`） · catalog-lifecycle-validation.json（本地证据 `analysis/cod20-r91-mdl3-20261031/r16/catalog-lifecycle-validation.json`）

## B04　同号版本资源相似，服务却不兼容

**旧 BSL · 0.4.79 BSL5**

BSL5 继承 79 非 Lua 资源及 GPU 数据，外观、菜单、GUI 仍有 BSL 服务实现。音频 27 项使用注入式 waveOut 测试替身。

**排查与处理**　纹理与身份可比对，音频驱动、GUI、菜单接口不能混用。以入口调用和包哈希选分支。

**验证方法**　同号包逐项比对主 Lua、音频服务、安装选项和 GPU 数据，区分探针与正式包。

关联用例　见本条验证方法

依据　bsl-service-preservation.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/bsl-service-preservation.json`） · audio-tests.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/audio-tests.json`） · loaders.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/loaders.csv`）

## M01　更新后收到重复事件或切换任务还有旧字幕

**MDL · 早期 MDL → 170**

任务、玩家和服务实例会变化。旧回调继续写状态可导致跨任务污染。

**排查与处理**　核对当前 HD2Data 实例、任务 epoch、时间、frame、peer、实体及语义 ID。重绑时退订，断开或切换任务丢弃旧证据。

**验证方法**　变更目录和服务实例，向旧回调送入相同事件，核对订阅失败数及重复反馈。

关联用例　T30

依据　catalog-lifecycle-validation.json（本地证据 `analysis/cod20-r91-mdl3-20261031/r16/catalog-lifecycle-validation.json`） · [COD20.lua](../../src/entry/en/COD20.lua)

## M02　中重型击杀变成白骷髅或爆头漏报

**MDL · 145–146、151、170**

个人统计只有增量，没有受害者 ID。死亡镜像、类型和统计顺序不固定。旧版在提前或晚到 380 ms 有退化。

**排查与处理**　按任务和目标合并死亡镜像，优先消耗有证据的目标。统计仍有余量才考虑匿名提示。常规和补判窗口分别看约 350 与 500 ms，不统一延迟。

**验证方法**　关闭夹具自动补统计。测试同帧、±380 ms、边界外、重复死亡、队友死亡同时另一笔本人统计。单看 XP 不足以判断图标正确。

关联用例　T01、T02、T03、T04、T05

依据　release145.md（本地证据 `analysis/mw-04120-perf-exec/release145.md`） · release146.md（本地证据 `analysis/mw-04120-perf-exec/release146.md`） · release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · [COD20.lua](../../src/entry/en/COD20.lua) · [offline.py](../../offline.py)

## M03　致死帧丢失头部事件

**MDL · 149–151**

Hub 0.7.5 在直接死亡分支可能缺最后部位差值。旧 149 逐单位检查中 148 条仅 103 条有独立头部证据。

**排查与处理**　同查 entity_damaged 与 entity_zone_damaged 的前后值和本人正伤害。只给同目标已识别头部作快照复核，普通标记与断头独立记账。

**验证方法**　本人命中后队友补枪、不同实体、过期、尸体消失、快照缺失都要测。对比分数、HEADSHOT、最终 icon.art 和实际音频请求。

关联用例　T13

依据　release149.md（本地证据 `analysis/mw-04120-perf-exec/release149.md`） · release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · mw-feedback.md（本地证据 `skills/hd2-kill-feedback/references/mw-feedback.md`）

## M04　虫族断头流血后又多算一次

**MDL · 151**

151 的 11 种流血头部需将头部破坏和后续死亡区分。早期候选在镜像登记后仍重报。

**排查与处理**　在登记死亡镜像前处理断头记录。151 的即时奖励为 25 XP、HEADSHOT、默认请求 16，记录期限 30 秒。强袭虫腹部流血另走死亡确认。

**验证方法**　两只断头目标与一只蹂躏者混合，统计先后互换，再跨任务。断头目标后续死亡不追加击杀分、计数、声音或图标。

关联用例　T14

依据　release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · mixed-bleed.json（本地证据 `analysis/mw-04120-perf-exec/checks151e/mixed-bleed.json`）

## M05　眼部、头甲和弱点全被当爆头

**MDL · 151–153**

移动工厂 head_body 与头甲、颈部分离。152 的五种 eye 用严格致死条件，153 又调整了优先级。

**排查与处理**　移动工厂核对从零起第 17 区以及本人击杀。153 中 Watcher、Obtruder 优先按炮台，其余 eye 可沿用有效头部标记。别把 152 预期当通用现行规则。

**验证方法**　先破眼再打身体、同击多区、只破头甲、无本人归属分别回放。记录模型与部位 ID，比较 152 和 153。

关联用例　T15

依据　release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · release152.md（本地证据 `analysis/mw-04120-perf-exec/release152.md`） · release153.md（本地证据 `analysis/mw-04120-perf-exec/release153.md`）

## M06　飞行单位或载具要等坠毁才计分

**MDL · 126、132**

自动扫射机曾在主血清零后等约 5.2 秒；炮舰引擎与 Vox 主体采用不同证据。

**排查与处理**　自动扫射机核对身份、本人正伤害和主血清零，后续坠毁及迟到统计去重。不要把任意部件受损等同整机死亡。

**验证方法**　126 炮舰首个引擎损失 +50，Vox 主体归零且未倒地 +200。132 自动扫射机 +50。另测非致命、重复、外方和同帧多目标。

关联用例　T16

依据　release126.md（本地证据 `analysis/mw-04120-perf-exec/release126.md`） · release132.md（本地证据 `analysis/mw-04120-perf-exec/release132.md`）

## M07　破坏导弹架出现整车击杀

**MDL · 149**

强化侦查纵步者两侧导弹架和车体是独立实体。

**排查与处理**　区分 A8173FBA5DEC35C3、397FB7E4883AF100 与车体 9076EEED17FCEE35。架子走命中请求，服从静音、音量。

**验证方法**　先破架，再收到伤害与死亡镜像，最后击毁车体。预期架子命中一次且无击杀分，车体只计一次。

关联用例　T07、T17

依据　release149.md（本地证据 `analysis/mw-04120-perf-exec/release149.md`） · mw-feedback.md（本地证据 `skills/hd2-kill-feedback/references/mw-feedback.md`）

## M08　虫洞关闭无分或同一构筑加两次

**MDL · 143–147、165、170**

生成与伤害可能提供 pos，死亡或关闭使用 position；镜像事件的 entity_id 可不同。

**排查与处理**　保留最近有效位置。有效关闭要求 level 为正。生成点和普通构筑优先稳定单位键，炮台优先网络编号，排除 4294967295。

**验证方法**　无位置死亡后补关闭、关洞后 250 ms 内补本人伤害、同单位多编号、两单位同爆和任务切换。联合场景保留两笔独立目标。

关联用例　T18、T28

依据　release143.md（本地证据 `analysis/mw-04120-perf-exec/release143.md`） · release147.md（本地证据 `analysis/mw-04120-perf-exec/release147.md`） · release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · [COD20.lua](../../src/entry/en/COD20.lua)

## M09　队友炮台或 SEAF 爆炸被算给自己

**MDL · 148、165、170**

先前本人伤害或距离不足以证明致死归属。缺少来源或队友证据晚到仍可能产生误判。

**排查与处理**　分别检查普通击杀与构筑。记录 creditor_peer、killer_peer、致死实体及爆炸来源。明确外方证据先到应阻止计分，无归属 SEAF 推断是遗留风险。

**验证方法**　SEAF 与枪击同帧、同一炮多杀、队友炮台补刀、外方迟到 20 ms、统计晚到 380 ms。记录误报，不能把 158 的严格规则当作 170 已覆盖。

关联用例　T06、T19、T27

依据　release148.md（本地证据 `analysis/mw-04120-perf-exec/release148.md`） · release158.md（本地证据 `analysis/mw-04120-perf-exec/release158.md`） · release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · [COD20.lua](../../src/entry/en/COD20.lua)

## M10　炮台额外多出 50 XP 或虫卵计数错误

**MDL · 153、165、170**

炮台与普通敌人可能竞争同一笔统计。构筑分数、炮台分数和虫卵批次不同。

**排查与处理**　先核对普通击杀与统计余量，再检查独立构筑键。153/165 规则为炮台 +100 ATTACKER、普通构筑 +200 NEUTRALIZED、任务虫卵每枚 +10。

**验证方法**　普通击杀与炮台同时死亡，统计延后 380 ms，叠加虫卵批次。分开数分数、标签、图标和声音。

关联用例　T20

依据　release153.md（本地证据 `analysis/mw-04120-perf-exec/release153.md`） · release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · [COD20.lua](../../src/entry/en/COD20.lua)

## M11　文本变成矩形或故障后一直回退

**MDL · 134、169、170**

单个缺字和渲染接口失败可产生相似症状。169 补齐 MW2019 的 Z，解决 NEUTRALIZED 的回退。

**排查与处理**　先看缺字是否固定复现，再注入创建失败、更新返回 false、抛错。短暂降级后要能恢复位图，不要永久禁用。

**验证方法**　三档分辨率、两种风格、自定义开关逐项测。169 记录的矩形次数 1456 → 0。170 位图用例还检查阴影层与正文数量。

关联用例　T09、T21

依据　release134.md（本地证据 `analysis/mw-04120-perf-exec/release134.md`） · validation169.json（本地证据 `analysis/mw-04120-perf-exec/validation169.json`） · validation170.json（本地证据 `analysis/mw-04120-perf-exec/validation170.json`） · [bitmapAudit170.py](../../tests/bitmapAudit170.py)

## M12　字幕软阴影错位，XP 跳动时出现重影

**MDL · 139、170**

139 的 COD16 烘焙阴影和 170 的 COD20 专用遮罩分属两种路径。

**排查与处理**　核对字形补边、原点、缩放与辉光。170 每档 221 份阴影，正文和落定 XP 分开。不要在另一风格重复叠加。

**验证方法**　motion 检查 948 和 949 层的进入、停留和清空。bitmapAudit 检查文本、非矩形回退及自定义外观。

关联用例　T08

依据　release139.md（本地证据 `analysis/mw-04120-perf-exec/release139.md`） · validation170.json（本地证据 `analysis/mw-04120-perf-exec/validation170.json`） · [motion170.py](../../tests/motion170.py) · [bitmapAudit170.py](../../tests/bitmapAudit170.py)

## M13　高连杀时分数正确，字幕或图标像被吞掉

**MDL · 127–128、137、166**

计分、字幕合并、KillChains 入场和 UI 退场各有时钟。录像中的 3520 与合成回放 3790 不能直接比较。

**排查与处理**　按字幕对象最终计数求和，图标按实际取得绘制句柄的不同对象计数。总分与动画跳数分开，XP 和最后字幕同步结束。

**验证方法**　同帧 20 杀、32 杀、64 杀、退场中再击杀。166 的时长 1–5 秒，步长 0.5，默认 2.5。重复合并刷新，排队会延长整轮。

关联用例　T22

依据　release127.md（本地证据 `analysis/mw-04120-perf-exec/release127.md`） · release128.md（本地证据 `analysis/mw-04120-perf-exec/release128.md`） · release137.md（本地证据 `analysis/mw-04120-perf-exec/release137.md`） · release166.md（本地证据 `analysis/mw-04120-perf-exec/release166.md`）

## M14　连击预览不累加、退场残影或被菜单盖住

**MDL · 141、155、167–168**

155 前重复点击可覆写状态，167 修复预览计数，168 将菜单计数与实战层分开。

**排查与处理**　预览独立编号，按回调顺序入队。超时、关闭菜单和实战接管均须清理。静态外观预览和连杀预览分开测。

**验证方法**　测 14、15、16 杀退场及同帧十连点。168 预览层 981/986，实战层 801/806。完整流程为 6 击杀和 2 摧毁。

关联用例　T23

依据　release141.md（本地证据 `analysis/mw-04120-perf-exec/release141.md`） · release155.md（本地证据 `analysis/mw-04120-perf-exec/release155.md`） · release167.md（本地证据 `analysis/mw-04120-perf-exec/release167.md`） · validation168.json（本地证据 `analysis/mw-04120-perf-exec/validation168.json`）

## M15　菜单能响，实战静音或一项失败拖住全池

**MDL · 136、142、170**

上传、就绪、入队和播放请求是不同阶段。预览可能走短片段。

**排查与处理**　逐键记录上传拒绝和重试，失败项让后续先走。136 退避为 0.25、0.5、1、2、4 秒。恢复后不补播过期请求。

**验证方法**　测总开关、音量零再恢复、切换后首次触发。轻中型爆头映射 14/15/16/11/12/13，默认第三，重型另测。请求成功不代表实机可听。

关联用例　T24、T29

依据　release136.md（本地证据 `analysis/mw-04120-perf-exec/release136.md`） · release142.md（本地证据 `analysis/mw-04120-perf-exec/release142.md`） · [COD20.lua](../../src/entry/en/COD20.lua)

## M16　默认颜色改了却看不到，或重启后设置丢失

**MDL · 136、154–157、167**

保存的自定义外观优先。构筑图标还受管理器选择影响。

**排查与处理**　先记入口、预设、自定义和应用前后值，再查重启读取路径。区别预设规范化与整组丢失。157 起两个 patch_15 互斥。

**验证方法**　全新设置与已有手动 RGB 各走星芒和旗帜。验证设置优先级、预览图和游戏资源分开。旧 backup136 原型不能作为现行恢复流程。

关联用例　T25

依据　release136.md（本地证据 `analysis/mw-04120-perf-exec/release136.md`） · release154.md（本地证据 `analysis/mw-04120-perf-exec/release154.md`） · release157.md（本地证据 `analysis/mw-04120-perf-exec/release157.md`） · release167.md（本地证据 `analysis/mw-04120-perf-exec/release167.md`） · mw-feedback.md（本地证据 `skills/hd2-kill-feedback/references/mw-feedback.md`）

## M17　空闲省了时间，首次击杀仍卡顿

**MDL · 129–133、138**

把所有缓存移到首帧会转移开销。138 单片段首次分配从 819.04 降至 32.11 KiB，用完全部片段则约 821.55 KiB。

**排查与处理**　复用当帧快照、按需构建片段、状态变化才重绑。保留事件接收、重试与清理。区分 Lua 分配、提交帧和真实 GPU 开销。

**验证方法**　同 VM、分辨率、风格和设置交错运行。测空闲、首次、15 秒后再次、持续和同帧爆发，分别记首帧、均值、P99、绘制量、首个音画请求。

关联用例　T26

依据　release129.md（本地证据 `analysis/mw-04120-perf-exec/release129.md`） · release130.md（本地证据 `analysis/mw-04120-perf-exec/release130.md`） · release131.md（本地证据 `analysis/mw-04120-perf-exec/release131.md`） · release133.md（本地证据 `analysis/mw-04120-perf-exec/release133.md`） · release138.md（本地证据 `analysis/mw-04120-perf-exec/release138.md`） · report.md（本地证据 `analysis/mw-bf-5way-20261213/report.md`）

## M18　ZIP 变小却不能证明显存下降

**MDL · 135、157、170**

管理器会选择互斥资源。压缩大小、可安装数据和显存不是同一个量。

**排查与处理**　按用户实际组合统计 DDS 及完整 mip 链，按资源身份与内容去重，分开计主段和 GPU。

**验证方法**　135 自定义准星组合减少 23.63 MiB，代价是线臂下限从 15% 到 25%。157 起每语言 36 组合，覆盖三档分辨率。

关联用例　见本条验证方法

依据　release135.md（本地证据 `analysis/mw-04120-perf-exec/release135.md`） · release157.md（本地证据 `analysis/mw-04120-perf-exec/release157.md`） · options.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/options.csv`）

## M19　旧目录缺失导致重建失败

**MDL · 170 r02**

历史脚本会导入旧清单和中间包。新工程的 BUILD.json 保留父路径用于内容一致性。

**排查与处理**　从 r02 的 main.py 进入，使用 layout 和 baseline，不从历史脚本开始。区分旧构建依赖与当前取证文件。

**验证方法**　严格模式逐包核对 ZIP、四份入口、资源范围与伴随文件。开发模式不能替代发布验收。

关联用例　见本条验证方法

依据　[README.md](../../README.md) · project.json（本地证据 `analysis/mw-mdl-main/r02/project.json`） · README.md（本地证据 `analysis/project-management/mw-deps-20261221-r01/README.md`）

## M20　测试值一致但报告摘要不同

**MDL · 170 r02**

首轮与第二轮 bitmapAudit 的 JSON 摘要不同，比较解码后的 rows 都等于同一参考。

**排查与处理**　按字段和行序逐项比较。需要稳定摘要时先排序对象键，保留数组顺序。包文件仍要求字节哈希一致。

**验证方法**　先核对两份参考文件和包 SHA-256，再比较结构化结果。不得只忽略差异或把所有数组排序。

关联用例　见本条验证方法

依据　README.md（本地证据 `analysis/mw-mdl-main/r02/README.md`） · [offline.py](../../offline.py) · [bitmapAudit170.py](../../tests/bitmapAudit170.py)