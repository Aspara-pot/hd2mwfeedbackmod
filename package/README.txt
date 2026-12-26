0.4.187 | Raise both WZ1 heavy headshot accents by three semitones. Keep the existing gain.
0.4.186 | Exclude Hive Guards and light/medium Illuminate from armor breaks. Add Devastator shield destruction.
0.4.185 | Preserve confirmed armor breaks across rapid hits and expand verified plate coverage.
0.4.184 | Recover delayed fatal head evidence for Impalers, Dragonroaches, both Factory Striders and both Jet Brigade Hulks. Preserve local Vox Engine head damage from zone-only events. DOT markers and sound share a 214 ms interval, reducing the marker rate by 30%.
0.4.183 | Heavy head and eye kills now check delayed zone evidence before choosing the caption, icon and sound.
0.4.182 | All resolutions share the same headshot data. Both crosshair options share preview audio. No audio or image re-encoding.
0.4.181 | WZ1 heavy headshots alternate between 07 and 04 at the same 40% boost. Structure destruction always uses the starburst.
0.4.180 | WZ1 heavy headshots only: accents 06/04/07 play 40% louder at the original pitch.
0.4.179 | Matched WZ1 layered headshot loudness to WZ2 and WZ3. Heavy kills using WZ1 share this mix.
0.4.178 | WZ1 headshot selection on heavy kills uses accents 05/03. Heavy headshots use 06/04/07 at +3 dB. Preview follows the same routing. Light and medium WZ1 headshots share the unboosted heavy kill pool. Removed 01, 02, 08 and obsolete WZ1 premixes.
0.4.177 r2 | Smoother Killchains icon halo gradients.
0.4.177 | Killchains icons use softer gray shadows with upper-left lighting and zero offset.
0.4.176 Replay the active caption on count changes. Unified soft KillChains shadows, shared masks and retired white-core style. Recover typed feedback for verified deaths and delayed credit.
0.4.175 WZ1 shooter headshot. Eight impacts with a separately timed alert and low-frequency layer. Restored dry alias gain, pitch and random offsets. MW intervals remain 120/45 ms.
0.4.174 WZ1 Headshot only. Dedicated body and eight shuffled accents. Accents have a separate 45 ms interval and up to three voices. Select WZ1 Headshot for light/medium or heavy enemies. Defaults unchanged.
0.4.173 Audio edition based on 0.4.171 without the kill feed. Direct hits 45 ms. Kills and headshots share 120 ms with armor breaks, which can interrupt normal kills. No delayed replay. Hit ducking -15 dB (5/100/150 ms). Frame-based ramps require MDL audio API 2.
DOT and direct hits share the 45 ms interval. Construction and turret breaks share a separate 120 ms interval. Both kill and construction sounds duck hits. No queued replay.
0.4.171 Count a lethal face break once with tier and headshot awards. Restore COD16 glyph shadows. Added Off for light/medium headshots, heavy headshots and construction breaks.
0.4.170 Based on 0.4.169. Soft shadows for COD20 captions and settled XP.
0.4.169 Based on 0.4.168. Add the MW2019 Z bitmap for NEUTRALIZED.
0.4.168 Based on 0.4.167. Raise the streak counter during menu previews.
0.4.167 Based on 0.4.166. KillChains colors and preview counter with rolling fade.
0.4.166 Based on 0.4.165. Shared XP and caption duration slider (1-5 s, default 2.5 s).
0.4.165 Based on 0.4.157. Shared installation and turret attribution with short blast reordering and separate rewards.
0.4.156 Default colors: structure #2FCEFF, turret #8AFF88.
0.4.155 Updated palette. Light, medium and heavy previews, headshots and turret destruction. Click repeatedly to build a preview streak.
0.4.153 Eye hits follow head rules. Turrets +100 ATTACKER. Structures +200 NEUTRALIZED.
0.4.152 Count a destroyed War Strider eye or a lethal final eye hit as a headshot.
0.4.151 Recover delayed Berserker and Shrieker headshots, announce decapitation once without a second kill and count destroyed Factory Strider head bodies.
0.4.150 Use the bold Skill Shot installation icon and recheck cached head health while awaiting kill credit.
0.4.149 Improve headshot feedback and play hit sounds for Reinforced Scout Strider rocket rails.
0.4.148 Check sentry ownership for structures and recover verified SEAF artillery kills.
0.4.147 Fix missed and duplicate structure destruction feedback.
0.4.146 Correct medium and heavy kill attribution, Leviathan icons and Vox Engine duplicates.
0.4.145 Recover late Dragonroach deaths up to 500 ms after unmatched kill stats.
0.4.144 Fix Dragonroach heavy Killchains icons and delayed kill attribution.
0.4.143 Fix Bile Titan hole destruction feedback and duplicate attribution.
0.4.142 Added Warzone 1, 2 and 3 kill sounds to light/medium headshots. Defaults unchanged. Enlarged the COD16 armor-break icon by 10% and moved it slightly closer to the crosshair.
0.4.141 Smooth the streak counter exit and stabilize its position during the final blink.
0.4.140 Recover verified medium kills for KillChains, XP and KINGSLAYER.
0.4.139 Baked COD16 bitmap text shadows, including customized colors and XP.
0.4.138 Load COD20 hitmarker frame metadata on first use of each clip.
0.4.137 Queue every KillChains icon and caption, keep XP until the last caption fades and preserve existing XP animations.
0.4.136 Retry unavailable sounds independently so one failed upload cannot block the other effects.
0.4.135  Custom hitmarker arm length now ranges from 25% to 200% (default 115%). Lower saved values clamp to 25%. Unused stroke textures removed. All retained pixels and mip levels are unchanged.
0.4.134 reuses fixed icon geometry and stable score layers and retries failed COD16 bitmaps with backoff.
0.4.133 reuses unchanged settings and icon layout data while keeping feedback timing intact.
0.4.132 reports an Autonomous Strafer kill when local damage depletes its main health. The crash will not repeat the reward.
0.4.131 reduces idle updates and repeated HUD work, and reuses numeric scratch storage.
0.4.130 skips completed glyph warmup, limits failed counter cleanup retries, reuses private event storage and spreads audio health checks over time.
0.4.129 reduces repeated processing of damage and kill events, recycles pending entries and retires expired hit proofs.
0.4.128 limits each COD16 XP animation to the first four jumps, then shows the exact total. Reuses caption renderers during bursts.
0.4.127 indexes ordinary death events, batches confirmation work and prepares burst icons across frames without delaying scores or audio.
0.4.126 fixes Vox Engine body health and Gunship MAYDAY feedback at first engine loss. Vox Engine now displays SILENCE IS IRON.
0.4.125 always uses 60 FPS counter and KillChains motion, COD20 coarse XP interference and the COD20 caption light sweep. The three switches are removed. Other settings are unchanged.
Reduced redundant counter, reticle and caption work in short kill sequences.
Measured caption hot-path optimizations; corrected ordinary-style KillChains glow hues; saved Default/Custom appearance shortcuts.
Medium ordinary-kill glow width/center corrected; rapid sequential preview with compact preview-only audio.
Construction glow follows its icon color; medium glow width aligned. All feedback previews use full-opacity KillChains; full hit/kill sequence respects selected sound duration.
KillChains light strips follow each unit tier icon color, including custom colors and both skull/headshot shapes.
Global150ms DOT marker/audio throttle and measured runtime performance improvements; kill audio MDL limits retained.
Kill audio spacing respects the MDL interval with low-latency audio enabled; configurable per-wave cap retained.
Stalker kill caption: NO TAILGATING, with complete bitmap glyphs and existing caption order.
New bitmap captions for War Strider, Factory Strider, Hulk, Impaler and Tanks; existing caption order retained.
Harvester: FIRE THE JAVELIN; Gunship, Autonomous Strafer and Stingray: MAYDAY.
Synchronize observed DOT damage feedback; remove fixed DOT cadence and stale audio backlog.
Add selectable low-latency hit and kill audio with prioritized selected-clip preparation.
Start the first COD20 caption without extra queue delay and correct fallback hit frame timing.
Fix missing caption glyphs when repeated kills refresh custom subtitles.
KillChains uses full skulls for standard kills and headshot skulls for confirmed headshots in all three tier colors.
v0.4.106: Preserve RADIO SILENCE when VOX fatal damage and local kill credit precede delayed death; reject duplicate death confirmations. Aircraft engines, handheld parts and scout rocket kills checked.
v0.4.105: Fix missing COD20 caption glyphs during custom-font initialization; preserve native glyph bounds on fallback. Verify both subtitle styles.
v0.4.104: Keep the native COD16 blue armor-break icon square at its existing center, without stretching. COD20 unchanged.
v0.4.103: Merge repeated captions as label Xn; verify Impaler leg-body rewards; shorten update summary.
v0.4.102: confirmed local leg BODY destruction awards independent25XP and LOW BLOW immediately, once per physical leg, without fabricating death/headshot/audio. Separate KillChains glow bitmap from icon; restore its independent defaultON switch. Remove superseded combined frames; keep all font tiers, original icons, quality and audio. Scalar approval expiry skips unchanged table walks.
v0.4.101: COD16 blue armor-break texture verified pixel-exact to the requested native64x64 PNG; reused unchanged. COD20 graphics unchanged. Added Armor-break volume0-100(default50) directly below its sound selector, retaining the existing kill master mute. r21/v0.4.84 Modern hit source PCM/default mix match the baseline. Per latest request, remove measured silent/near-silent prefixes from15 active hit/kill/headshot/friendly/DOT/heavy variants; every retained PCM sample is unchanged. Remove Modern hit additional25ms due delay. Other event,scoring and graphics behavior preserved.
v0.4.100: Two-stage decapitation audio for Warrior MK2/MK3, Spore Burst Warrior, Hive Guard and Brood/Alpha Commanders. Exact locally destroyed face/head plays the selected light/medium headshot cue; explicitly local attributed death plays normal kill audio. Decapitation instantly awards25 and HEADSHOT; death and other events then add their own points with the existing sequential animation, without repeating25. Fixes face-zone mapping and delayed-death association/stat-window loss.
v0.4.99: Added independent Light/medium headshot sound (default WZ3 Headshot) and Heavy headshot sound (default WZ2 Headshot), each with WZ1/WZ2/WZ3 choices and its own preview. A confirmed headshot uses one selected headshot cue through the existing kill sound queue, volume and toggle. Added exact local normal/spore Bile Titan left/right back-plate destruction audio and blue hitmarker/armor icon. Existing PCM, headshot detection/XP animation, constructionWZ2/WZ1, armor and allies remain unchanged. Offline verified only; no deployment.
v0.4.98: Added WZ2 Kill to construction-break sound selection and made it the default. Reuses the existing COD19 ordinary kill PCM exactly. NEW is removed; OLD is renamed WZ1 Optic Unlock with saved index2 retained; construction toggle, independent volume, live play and preview share the choice. All0.4.97 headshot/armor/allied feedback remains. Offline verified only; no deployment.
v0.4.97: A local head hit qualifies as a headshot if the same player kills that enemy within 1.5 seconds. HEADSHOT is a separate reward: light50+25, medium100+25, heavy original rewards+100, with independently accumulating XP animation in both styles. Existing armor, allies, HUD fixes and all3 bitmap tiers retained. Uses the chosen approximate association policy; a lethal headshot without a preceding Hub head damage event may be missed. Offline verified only; no installation.
