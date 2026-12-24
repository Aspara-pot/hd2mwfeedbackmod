# 技术决策记录

[入口](README.md) · [故障手册](troubleshooting.md)

据历史证据回溯整理。现行指维护原则或当前直接祖先的选择，具体行为仍需按目标包验收。旁支只提供对照。

## D01　选择加载前置　·　现行

0.4.79 有同号 BSL5 和 MDL 两条线，旧 Runtime 使用另一套入口。LICENSE、LuaRuntime、Base64 中的 BSL 子串都不能判定依赖。

**选择**　170 只维护 MDL。看 host-calls、MDL3.audio、HD2Data、ModOptionsMenu 与实际启动日志。按完整路径和哈希锁定版本。

**何时复查**　宿主升级时重新核对服务和回调契约，不把旧服务当兼容后备。

故障索引　B04 R03　·　host-calls.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/host-calls.csv`） · loaders.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/loaders.csv`） · [COD20.lua](../../src/entry/en/COD20.lua)

## D02　分开管理器选项和游戏内风格　·　现行

COD20 和 Original 是两种准星入口。更换入口不等于切换 MW2019 / MW2023 风格。

**选择**　两语言各 2 准星 × 3 计数 × 3 分辨率 × 2 构筑。两个 patch_15 互斥。原生或关闭计数时允许缺 COD16Counter，可选字体也可缺。

**何时复查**　改 manifest 后既验 72 种静态组合，也验运行时风格。静态通过不保证管理器导入。

故障索引　M16 M18　·　release157.md（本地证据 `analysis/mw-04120-perf-exec/release157.md`） · options.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/options.csv`） · module-options.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/module-options.csv`） · [README.md](../../README.md)

## D03　匿名统计不绑定受害者　·　现行

多目标与乱序可能把别人的死亡分给自己。

**选择**　按任务、身份、本人证据核对明确事件，合并死亡镜像，剩余统计只允许匿名。不要把 500 ms 作为所有命中的固定等待。

**何时复查**　若 Hub 将来提供受害者 ID，重做匹配和双源去重测试。

故障索引　M02 M09　·　release145.md（本地证据 `analysis/mw-04120-perf-exec/release145.md`） · release146.md（本地证据 `analysis/mw-04120-perf-exec/release146.md`） · release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · [COD20.lua](../../src/entry/en/COD20.lua)

## D04　头部、眼部和断头分开　·　历史替换

152 对部分眼部要求同击致死，153 对优先级和眼伤窗口作了改变。旧的 149 表不足以描述后续规则。

**选择**　按精确模型和部位建立正例、反例。断头单独记账，炮台类别和眼部爆头先核优先级。

**何时复查**　新增实体或 Hub 快照语义变化时重新回放三族、流血、移动工厂及眼部。

故障索引　M03 M04 M05　·　release149.md（本地证据 `analysis/mw-04120-perf-exec/release149.md`） · release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · release152.md（本地证据 `analysis/mw-04120-perf-exec/release152.md`） · release153.md（本地证据 `analysis/mw-04120-perf-exec/release153.md`）

## D05　158–164 探索误报与漏报的取舍　·　旁支

158 收紧归属后无来源关闭会漏报。159 统一等待增加约 400 ms 延迟。160 从 158 重建。162 恢复部分推断，163 回退普通构筑，164 再约束时序。

**选择**　保存对应反例和原始夹具，不把所有尝试累加到新版。158 有效对照是 before2.json，首次 before 误带本人归属。

**何时复查**　比较严格与补偿策略时同时记误报率、漏报率与延迟，合成错序不能证明实机频率。

故障索引　M08 M09　·　release158.md（本地证据 `analysis/mw-04120-perf-exec/release158.md`） · before2.json（本地证据 `analysis/mw-04120-perf-exec/checks158/before2.json`） · release159.md（本地证据 `analysis/mw-04120-perf-exec/release159.md`） · release160.md（本地证据 `analysis/mw-04120-perf-exec/release160.md`） · release162.md（本地证据 `analysis/mw-04120-perf-exec/release162.md`） · release163.md（本地证据 `analysis/mw-04120-perf-exec/release163.md`） · release164.md（本地证据 `analysis/mw-04120-perf-exec/release164.md`）

## D06　165 从 157 再分支　·　现行

165 直接以 157 为父包。158–164 的敌人、爆头与 SEAF 改动未整体合入。

**选择**　普通构筑按有效单位合并，炮台优先网络号。未知外方冲突距离 9。乱序爆炸允许晚至约 100 ms，明确外方在先时阻止计分。

**何时复查**　本人伤害后队友归属迟到仍有误报风险。测试 30、100、110、2100 ms，不能照搬 164 的零容忍。

故障索引　M08 M09 M10　·　release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · joint.json（本地证据 `analysis/mw-04120-perf-exec/checks165/joint.json`） · [COD20.lua](../../src/entry/en/COD20.lua) · lineage.csv（本地证据 `analysis/project-management/mw-deps-20261221-r01/lineage.csv`）

## D07　动画降载不改账本　·　现行

同帧高杀时逐项播放会造成积压，画面总数不能替代计分正确性。

**选择**　保留完整计分与音频时点，分摊图标工作。COD16 同轮最多四跳，COD20 维持三段。字幕按合并数验证，XP 与末行同步退场。

**何时复查**　修改滚动或间距后复测有限图标、连击重入、不同帧率和退场节奏。

故障索引　M13 M14　·　release127.md（本地证据 `analysis/mw-04120-perf-exec/release127.md`） · release128.md（本地证据 `analysis/mw-04120-perf-exec/release128.md`） · release137.md（本地证据 `analysis/mw-04120-perf-exec/release137.md`） · release141.md（本地证据 `analysis/mw-04120-perf-exec/release141.md`） · release166.md（本地证据 `analysis/mw-04120-perf-exec/release166.md`）

## D08　分离预览和实战　·　现行

同帧多次预览会复用编号，甚至污染实战计数。

**选择**　预览按回调序列分配身份，使用独立状态和图层，实战接管清理。

**何时复查**　新增预览按钮时测试十连点、退出、实战打断及重开。

故障索引　M14　·　release155.md（本地证据 `analysis/mw-04120-perf-exec/release155.md`） · release167.md（本地证据 `analysis/mw-04120-perf-exec/release167.md`） · validation168.json（本地证据 `analysis/mw-04120-perf-exec/validation168.json`）

## D09　独立重建与严格校验　·　现行

旧构建在导入阶段会拉取历史包，删除工作副本可能令旧回放断链。

**选择**　r02 依赖本地分层资源与源码。严格模式重建对比字节，开发模式只作内部试验。原始 ZIP 仍作审计依据。

**何时复查**　新版本改动布局、文件名或 GUID 时必须重新建基线，不能解除检查后冒充原版。

故障索引　M19 M20　·　[README.md](../../README.md) · project.json（本地证据 `analysis/mw-mdl-main/r02/project.json`） · README.md（本地证据 `analysis/mw-mdl-main/r02/README.md`） · README.md（本地证据 `analysis/project-management/mw-deps-20261221-r01/README.md`）

## D10　性能指标各自负责　·　现行

预热、分配、单帧耗时、绘制请求、包体、显存和游戏 FPS 不是同一指标。

**选择**　按冷热、持续、爆发分层。时间和绘制计数分开，交替新旧顺序。统计实际选中纹理和 mip。

**何时复查**　若现场仍卡顿，采集版本、设置、事件时序和帧时间，再判断脚本能解释多少。

故障索引　M17 M18　·　release130.md（本地证据 `analysis/mw-04120-perf-exec/release130.md`） · release133.md（本地证据 `analysis/mw-04120-perf-exec/release133.md`） · release135.md（本地证据 `analysis/mw-04120-perf-exec/release135.md`） · release138.md（本地证据 `analysis/mw-04120-perf-exec/release138.md`） · report.md（本地证据 `analysis/mw-bf-5way-20261213/report.md`）