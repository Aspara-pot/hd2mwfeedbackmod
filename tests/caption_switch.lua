local options_source,expect_bug=select(6,...)
print=function()end;_G.CowboyBingusModLoader=nil
local O=assert(loadstring(options_source))();local opts=O.new({fallback_owner=function()return'mods/codex/cod20_kill_feedback'end});_G.ModOptionsMenu=opts.api
local open=true;_G.MDL={visible=function()return open end}
local assets,plays={},{};local stop_calls,release_calls=0,0
local audio={api=1}
function audio.define_format()return true end
function audio.pool()return true end
function audio.upload(ns,k,b)assets[k]=b;return true end
function audio.ready(ns,k)return assets[k]~=nil end
function audio.play(ns,k,o)assert(assets[k]);plays[#plays+1]={key=k,role=o.role,volume=o.volume};return true end
function audio.stop()stop_calls=stop_calls+1;return true end
function audio.release()release_calls=release_calls+1;return true end
function audio.state()return'ready'end
_G.MDL3={audio=audio}
local h={api=1,epoch=1,entries={}}
function h.state()return'ready','fixture'end
function h.mission()return{in_mission=true,epoch=h.epoch,now=10}end
function h.player()return{entity=10,life='alive',position={x=0,y=0,z=0}},0 end
function h.event_status()local t={};for _,s in pairs(h.entries)do t[s.event]={status='active',subscribers=1}end;return t end
-- Positive-case fixtures supply an independent local stat delta for each real kill.
-- Rejection/ordering/missing-credit paths are exercised by test_enemy_attribution.py without this helper.
function h.fixture_certificate(name,e)
 if not((name=='entity_killed'or name=='entity_died'and e.semantic_id=='enemy/v1/terminids/impaler')and e.local_killer==true and e.avatar~=true and e.entity_id~=nil)then return end
 local key=tostring(e.mission or h.epoch or 1)..'/'..e.entity_id
 h.fixture_seen=h.fixture_seen or{};if h.fixture_seen[key]then return end;h.fixture_seen[key]=true
 h.fixture_total=(h.fixture_total or 0)+1
 local credit={event='player_kill_credited',local_player=true,kills=1,total=h.fixture_total,mission=e.mission or h.epoch or 1,time=e.time or 1,frame=e.frame or 1}
 for _,sub in pairs(h.entries)do if sub.enabled and sub.event=='player_kill_credited'then sub.callback(credit)end end
end
function h.on(name,fn,o)local key=o.id;local s={event=name,callback=fn,enabled=true};function s:unsubscribe()h.entries[key]=nil end;function s:disable()self.enabled=false end;h.entries[key]=s;return s end
function h.fire(name,e)e.event=name;e.mission=h.epoch;e.time=10;e.frame=1;h.fixture_certificate(name,e);for _,s in pairs(h.entries)do if s.enabled and s.event==name then s.callback(e)end end end
_G.HD2Data=h
local state={values=opts.values,pending={}};opts.api.get=function(id)local pending=state.pending;return state.values[id]end
local M=assert(loadstring(source))();local observed={};local function tick(n)for _=1,n or 1 do _G.update(.05);assert(M.active and not M.stopped,M.status);if (M.renderer.visible_nodes or 0)>0 then observed[M.caption_style]=true end end end
tick(40);assert(M.live_kills_available and M.live_hits_available and M.audio.status=='ready')
local function change(key,v)assert(opts.change('cod20_feedback.'..key,v))end

local initial=source:find('local PACKAGE_CAPTION_STYLE=2',1,true)and 2 or 1;local other=3-initial;local id='cod20_feedback.caption_style'
assert(M.caption_style==initial and opts.api.get(id)==initial,'initial='..tostring(initial)..' active='..tostring(M.caption_style)..' saved='..tostring(opts.api.get(id))..' menu='..tostring(M.menu_registration and M.menu_registration.reason)..' rejected='..tostring(M.menu_registration and M.menu_registration.rejected_id))
assert(opts.options[id]and opts.options[id].kind=='choice')
local serial=10000
local function kill()
 serial=serial+1;local q={entity_id=serial,enemy=true,local_killer=true,semantic_id='enemy/v1/terminids/scavenger_base',type='8FF0A839830A7692',position={x=40,y=0,z=0}};h.fire('entity_killed',q);return q
end
local function killsounds()local n=0;for _,v in ipairs(plays)do if v.role=='kill'then n=n+1 end end;return n end
local q=kill();tick(4);local xp,count=M.state.xp,M.state.count;local sound=killsounds()
state.pending[id]=other;tick();assert(M.caption_style==other and opts.api.get(id)==initial,'pending style failed')
assert(M.state.xp==xp and M.state.count==count and killsounds()==sound,'pending switch changed ledger/audio')
local f=M.caption_runtime.cores[other].frame(M.state,M.effective_config);assert(f.xp and f.xp.text==('+'..xp..(other==2 and' XP'or'')),'XP suffix cache retained previous style')
state.pending={};tick();assert(M.caption_style==initial,'cancel did not restore applied style')
change('caption_style',other);tick();assert(M.caption_style==other and opts.api.get(id)==other)
h.fire('entity_killed',q);tick(3);assert(M.state.xp==xp and M.state.count==count and killsounds()==sound,'switch lost dedup history')
-- Cleanup failure keeps old renderer/core active until retry succeeds.
local old=M.caption_runtime.renderers[other];assert(old and observed[other]);local clear=old.clear;old.clear=function()return false end
change('caption_style',initial);tick();assert(M.caption_style==other and M.caption_runtime.status=='cleanup_pending')
old.clear=clear;tick();assert(M.caption_style==initial and M.caption_runtime.status=='ready')
for i=1,20 do
 local target=i%2+1;change('caption_style',target);tick();local before=M.state.count;kill();tick(2);assert(M.state.count==before+1,'live kill lost while switching')
 change('preview_standard',true);tick(2);assert(M.previewing)
 change('caption_style',3-target);tick();assert(M.previewing,'switch cancelled demonstration')
 change('preview_stop',true);tick();assert(not M.previewing)
end
for style=1,2 do assert(M.caption_runtime.renderers[style]and observed[style],'selected caption style never submitted visible geometry: '..style)end
assert(M.state.count==count+20)
local native_custom=M.package_hit_feedback;assert(native_custom==custom,'native crosshair boundary changed')
-- Persistence into a fresh addon instance on the same actual options provider.
change('caption_style',other);tick();_G.shutdown();M=assert(loadstring(source))();tick(40);assert(M.caption_style==other,'saved selection lost on reload')
assert(M.package_hit_feedback==native_custom);_G.shutdown();assert(next(h.entries)==nil)
return{ok=true,styles=2,repeated_switches=40,pending_cancel=true,saved_reload=true,ledger_and_dedup_preserved=true,audio_not_replayed=true,cleanup_failure_retry=true,native_crosshair_profile_preserved=true,shutdown=true}
