# MW 开发经验

## 开发记录 #22

[任务 #22](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/22) · 对重甲专用素材离线重采样，保持双声道与原均方根电平，核对主体、低频、轻中甲重音及随机播放池不变。

<!-- end 开发记录 #22 -->

## 开发记录 #21

[任务 #21](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/21) · 独立盾牌只有一个部位，Hub 可能仅上报死亡。用精确盾牌身份、本地归属和破坏证据去重，核验不计击杀、手臂和未破盾不触发，保留巢穴守卫普通命中与击杀。

<!-- end 开发记录 #21 -->

## 开发记录 #20

[任务 #20](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/20) · 旧版碎甲等待 50 毫秒时，同一目标后续命中会覆盖待播事件，多目标也可能挤出记录。以 Hub 0.7 离线对照 21 种实体的 183 个部位及连续命中、双总线、归属和反例。只按已核对的部位和本地破坏增量触发。

<!-- end 开发记录 #20 -->

## 开发记录 #19

[任务 #19](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/19) · 以原 150 毫秒除以 0.70 计算新间隔。连续伤害回放逐帧核对标记与音频请求，分开验证原生准星入口和直接命中。

<!-- end 开发记录 #19 -->

## 开发记录 #18

[任务 #18](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/18) · 穿刺虫本体由本地死亡归属直接确认，复用短时部位复查但不消费个人统计。飞行分类、特殊致死部位及未解析身份要分别回放。Vox Engine 头部非致死，不从归零快照推断爆头。

<!-- end 开发记录 #18 -->

## 开发记录 #17

[任务 #17](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/17) · 0.4.181 和 182 回放均复现。Hub 可能省略致死帧伤害，先确认本地归属，仅为匹配重型死亡短暂复查同一实体的部位快照。首读已毁、超时或无可靠证据时保留普通击杀。

<!-- end 开发记录 #17 -->

## 开发记录 #16

[任务 #16](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/16) · 按资源 ID 和完整字节确认重复数据后移到必选共享层。逐组合核对依赖和音频顺序，保留分辨率专属纹理与配置。

<!-- end 开发记录 #16 -->

## 开发记录 #15

[任务 #15](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/15) · 通过播放音量调整，不改 PCM。回放检查单项试听与模拟击杀的实际音量，并对照原调试听波形。

<!-- end 开发记录 #15 -->

## 开发记录 #14

[任务 #14](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/14) · 分开核对起音与整体响度。补足主体延音，限制叠加峰值，延迟回调与即时播放使用同一音量规则。测试 25、50、100 三档。

<!-- end 开发记录 #14 -->

## 开发记录 #13

[任务 #13](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/13) · 核对实际播放与预览后清理音频，按共享池跨事件去重。回读确认每套资源仅含五条重音。检查器复核试听表纯删除，保留新增内容检查。

<!-- end 开发记录 #13 -->

## 开发记录 #12

[任务 #12](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/12) · 相同菜单名称按事件分流，重型普通击杀使用分层主体与独立重音池。重甲爆头独立增益副本避免影响轻中型。回放核对三层请求和随机轮换。

<!-- end 开发记录 #12 -->

## 开发记录 #11

[任务 #11](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/11) · 图标近远泛光与入场光条分开处理。按透明区权重平滑 RG，逐级核对 BA 不变，同时检查轮廓外的渐变和亮度。

<!-- end 开发记录 #11 -->

## 开发记录 #10

[任务 #10](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/10) · 用原位双尺度模糊和局部梯度调节轮廓明暗，避免平移。按预览公式核对阴影像素，逐级检查前景和泛光通道。

<!-- end 开发记录 #10 -->

## 开发记录 #9

[任务 #9](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/9) · 仅刷新字幕存活期不会重播入场。复用合并时间且保留原行出生时间。相同轮廓共用纹理，颜色仍走各自材质。击杀补偿依赖目标身份和本地归属，不从爆炸距离推断。

<!-- end 开发记录 #9 -->

## 开发记录 #8

[任务 #8](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/8) · 旧版八段试听受同步高增益主体遮盖。核对射手与受害者分支及低频引用，验证零与 149 毫秒边界、独立限频和停止预览清理。

<!-- end 开发记录 #8 -->

## 开发记录 #7

[任务 #7](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/7) · 普通重型击杀也使用原爆头素材。按事件和选项分流，重音独立限频，每轮随机无放回，跨轮避开上一条。回放核对连杀、预览与静音。

<!-- end 开发记录 #7 -->

## 开发记录 #6

[任务 #6](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/6) · 每隔 16 毫秒点六次构筑破坏曾发出六次请求。移除两层补播，击杀和构筑独立触发压低。菜单回调在帧末派发，需再推进一帧核对实际请求。

<!-- end 开发记录 #6 -->

## 开发记录 #5

[任务 #5](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/5) · 六次同帧击杀在旧版分六次发声。新版逐帧择一，仅接受后开启冷却并压低命中，使用模拟句柄核验替换与恢复，同时保留六次计分。

<!-- end 开发记录 #5 -->

## 开发记录 #4

[任务 #4](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/4) · 原生菜单字体可能无法显示数学乘号。用 ASCII 小写 x，按实际显示名称宽度加 8 个基准像素，发亮层和数字共用左锚点。检查中英文、60% 到 150% 缩放和动画落定。

<!-- end 开发记录 #4 -->

## 开发记录 #3

[任务 #3](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/3) · 用已确认的本地击杀入列，按任务、受害者编号和类型绑定来源。相同敌人与同一来源哈希才合并，保持最近增长的行。Hub 手持武器和爆炸归因属于推断，提供独立开关。用非任务快照验证六行单独预览、全流程预览与清理，检查匿名统计、外方、重复和乱序。

<!-- end 开发记录 #3 -->

## 开发记录 #2

[任务 #2](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/2) · 旧版本人断头只给 25 XP 且拦截后续死亡。用本地攻击者与明确的面部清零证据走完整击杀路径，保留死亡去重。回放 11 个目标的镜像、乱序、缺失、非致死和队友事件。独立静音追加选项以保留旧编号，恢复声音时检查播放请求。

<!-- end 开发记录 #2 -->

## 开发记录 #1

[任务 #1](https://github.com/Aspara-pot/hd2mwfeedbackmod/issues/1) · 开发包会随代码变化。日常回归用 dev，版本复现用锁定测试。关闭任务时核对推送提交和 test 作业，避免误用旧结果。

<!-- end 开发记录 #1 -->

历史快照见 [历史手册](history/README.md)。
