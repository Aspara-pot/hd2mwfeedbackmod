# 测试案例库

[入口](README.md) · [本次逐项结果](replay.csv) · [测试脚本](../../offline.py)

复跑指本轮从 mdl170r02 双语 ZIP 启动隔离回放。历史指沿用相应版本的既有报告。待补指建议的验证设计，未执行。

T01–T06 每组使用 1A7FCDFF98C664B0，关闭自动统计。斜线依次表示击杀增量、XP、模拟音频请求、连杀数、字幕标签数。T01–T07 各走双语言、双入口、双 VM、双风格共 16 组。T08 和 T09 是固定搭配，无全组合承诺。

## T01　重型目标正常　·　复跑

**输入**　同任务本人统计和死亡各一次，推进 720 ms

**判定**　1/200/1/1/2

关联故障　M02　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T02　死亡镜像重复　·　复跑

**输入**　同目标再次发送死亡，不补统计

**判定**　1/200/1/1/2

关联故障　M02　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T03　统计提前　·　复跑

**输入**　先送统计，380 ms 后才有死亡

**判定**　1/200/1/1/2

关联故障　M02　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T04　统计迟到　·　复跑

**输入**　先死亡，380 ms 后才有统计

**判定**　1/200/1/1/2

关联故障　M02　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T05　缺统计　·　复跑

**输入**　只送该重型目标本人死亡

**判定**　0/0/0/0/0，仅限此夹具

关联故障　M02　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T06　队友归属　·　复跑

**输入**　local_killer=false、killer_peer=other，不补统计

**判定**　0/0/0/0/0

关联故障　M09　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T07　命中反馈　·　复跑

**输入**　重置后 proof_hit heavy，推进 50 ms

**判定**　音频请求一次。自定义准星 hits 增一。未测导弹架专用路径

关联故障　M07　·　[offline.py](../../offline.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T08　动画　·　复跑

**输入**　三档位图、两组语言入口与构筑搭配，自定义开关各一次

**判定**　12 行与参考相同，检查正文阴影和落定 XP 出入、清空

关联故障　M12　·　[motion170.py](../../tests/motion170.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T09　位图　·　复跑

**输入**　每档两风格、两组语言入口，自定义开关各测 119 项，另测三种连杀显示

**判定**　12 行同参考，2856 次文字检查，无缺失和矩形回退

关联故障　M11　·　[bitmapAudit170.py](../../tests/bitmapAudit170.py) · test-296c1709b0.json（本地证据 `work/mw-mdl-main/builds/mdl170r02/test-296c1709b0.json`）

## T10　临时对象过期　·　历史

**输入**　帧末毒化临时槽，跨帧复用旧 Color 和 Vector，随后空闲重启

**判定**　r37 模型可失败，r38 保持引擎临时对象仅帧内使用

关联故障　R01　·　frame-lifetime-tests.json（本地证据 `analysis/cod16-kill-feedback-mod/r38-frame-lifetime-fix/frame-lifetime-tests.json`）

## T11　不可见世界　·　历史

**输入**　同一创建成功条件下切换实际渲染世界

**判定**　r05 可见 0，r10 可见 1

关联故障　B02　·　visible-world-regression.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/visible-world-regression.json`）

## T12　路由更换　·　历史

**输入**　延迟发现、替换 provider、清理重试

**判定**　只剩当前服务接收设置，检查公共 Apply 和滑杆

关联故障　B03　·　mom-router-validation.json（本地证据 `analysis/mw2019-2023-bsl-20261114/r10/mom-router-validation.json`）

## T13　致死帧缺失　·　历史

**输入**　普通蹂躏者同目标有效头部归零快照，与缺失快照比较

**判定**　149 有证据时 100 → 125 XP，并校验 HEADSHOT、最终图标和请求

关联故障　M03　·　release149.md（本地证据 `analysis/mw-04120-perf-exec/release149.md`） · mw-feedback.md（本地证据 `skills/hd2-kill-feedback/references/mw-feedback.md`）

## T14　断头并发　·　历史

**输入**　两个流血目标加一名蹂躏者，时间先后互换

**判定**　151 断头奖励一次，后续死亡不重复，另一目标正常

关联故障　M04　·　release151.md（本地证据 `analysis/mw-04120-perf-exec/release151.md`） · mixed-bleed.json（本地证据 `analysis/mw-04120-perf-exec/checks151e/mixed-bleed.json`）

## T15　眼部优先级　·　历史

**输入**　同一模型先破眼再身体补刀，与同击致死对照

**判定**　152 和 153 判据不同，按版本和炮台优先级分别判定

关联故障　M05　·　release152.md（本地证据 `analysis/mw-04120-perf-exec/release152.md`） · release153.md（本地证据 `analysis/mw-04120-perf-exec/release153.md`）

## T16　坠毁晚到　·　历史

**输入**　本地有效主血清零，5.2 秒后坠毁，再送统计

**判定**　132 自动扫射机首次 +50 MAYDAY，后续不追加

关联故障　M06　·　release132.md（本地证据 `analysis/mw-04120-perf-exec/release132.md`）

## T17　导弹架镜像　·　历史

**输入**　本人破左架或右架，再送死亡镜像与车体击杀

**判定**　149 架子只给一次命中，车体计一次击杀

关联故障　M07　·　release149.md（本地证据 `analysis/mw-04120-perf-exec/release149.md`）

## T18　构筑身份　·　历史

**输入**　同单位多实体，再比较两单位同时爆破，炮台加入无效编号

**判定**　165 同单位合并，两目标各自保留，炮台排除无效编号

关联故障　M08　·　release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · joint.json（本地证据 `analysis/mw-04120-perf-exec/checks165/joint.json`）

## T19　冲突晚到　·　历史

**输入**　本人先有伤害或附近爆炸，无归属死亡后 20 ms 才到队友证据

**判定**　157 可能先报 200，158 收紧，对照用 before2，禁止判为当前已修复

关联故障　M09　·　release158.md（本地证据 `analysis/mw-04120-perf-exec/release158.md`） · before2.json（本地证据 `analysis/mw-04120-perf-exec/checks158/before2.json`）

## T20　统计竞争　·　历史

**输入**　炮台、普通敌人同场，统计晚到 380 ms

**判定**　153 避免额外 +50，保留炮台与敌人各自奖励

关联故障　M10　·　release153.md（本地证据 `analysis/mw-04120-perf-exec/release153.md`）

## T21　接口故障恢复　·　历史

**输入**　分别让位图创建失败、更新返回 false、更新抛错，然后恢复

**判定**　134 回退可恢复，单次失败不得永久封锁

关联故障　M11　·　release134.md（本地证据 `analysis/mw-04120-perf-exec/release134.md`）

## T22　爆发和字幕　·　历史

**输入**　32 杀及 64 杀，按实际字幕对象合并，观察图标入场与退场

**判定**　137 合并总数正确，XP 与最后字幕同步退出，不按录像 XP 硬编码

关联故障　M13　·　release137.md（本地证据 `analysis/mw-04120-perf-exec/release137.md`）

## T23　计数器退场　·　历史

**输入**　14、15、16 杀，退场中再次击杀，检查位置和透明度

**判定**　141 比较最大帧间透明度变化、同步与清理

关联故障　M14　·　release141.md（本地证据 `analysis/mw-04120-perf-exec/release141.md`）

## T24　上传失败恢复　·　历史

**输入**　拒绝一个资源，观察后续上传再解除故障

**判定**　136 后续继续、失败项退避，恢复不追播过期项

关联故障　M15　·　release136.md（本地证据 `analysis/mw-04120-perf-exec/release136.md`）

## T25　构筑选项　·　历史

**输入**　星芒和旗帜分别对比手动着色与默认值

**判定**　157 仅选一个 patch_15，手动优先。预览边缘改动与资源本身分验

关联故障　M16　·　release157.md（本地证据 `analysis/mw-04120-perf-exec/release157.md`）

## T26　冷启动与内存　·　历史

**输入**　对照首次片段、全部片段、长时间交战和空闲恢复

**判定**　138 对照首访问分配下降，全部访问后可能略升，不能推导 FPS

关联故障　M17　·　release138.md（本地证据 `analysis/mw-04120-perf-exec/release138.md`）

## T27　混合队友归属　·　待补

**输入**　170 中队友死亡与本人另一目标统计同帧，加入同场无归属 SEAF

**判定**　不得按时间或距离单独认领。记录匿名提示、错认和漏报，保留失败序列

关联故障　M09　·　release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · [COD20.lua](../../src/entry/en/COD20.lua)

## T28　乱序爆炸边界　·　待补

**输入**　在当前 r02 复用 165 输入，分别晚到 30、100、110、2100 ms，控制其余证据

**判定**　只有时间窗口内可参与推断，超窗不能凭该爆炸得分，另测明确外方在先

关联故障　M08　·　release165.md（本地证据 `analysis/mw-04120-perf-exec/release165.md`） · joint.json（本地证据 `analysis/mw-04120-perf-exec/checks165/joint.json`）

## T29　静音和预览接管　·　待补

**输入**　170 实机记录预览中音量归零、恢复、任务进入和实战击杀

**判定**　逐键对应上传、播放请求和录音。实战接管后不残留预览状态

关联故障　M15　·　release136.md（本地证据 `analysis/mw-04120-perf-exec/release136.md`） · release167.md（本地证据 `analysis/mw-04120-perf-exec/release167.md`）

## T30　服务替换　·　待补

**输入**　当前 MDL 版本切换任务、断开重连后送入旧实例回调

**判定**　旧任务不新增得分，记录实际 Hub 版本、失败计数及订阅释放

关联故障　M01　·　catalog-lifecycle-validation.json（本地证据 `analysis/cod20-r91-mdl3-20261031/r16/catalog-lifecycle-validation.json`） · [COD20.lua](../../src/entry/en/COD20.lua)