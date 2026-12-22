from fixture import inputs,t
from scenario import scenario
from hub import SETUP
import support as f

def actual_inputs(lang='zh-CN',profile='COD20',tier='1080p',package=None,mode='main-only'):
 inp,keys=inputs(lang,profile,tier,package=package);inp=scenario(inp,mode);inp=dict(inp)
 s=inp['script'];a=s.index(b'local h={api=1,epoch=1,entries={}}');b=s.index(b'_G.HD2Data=h',a)+len(b'_G.HD2Data=h');s=s[:a]+SETUP.encode()+s[b:]
 a=s.index(b'function h.fire(name, e)');b=s.index(b'\nend',a)+len(b'\nend')
 fire=b"function h.fire(name,e)e.event=name;e.mission=epoch;e.time=time;e.frame=frame;if not e.fixture_no_credit then h.fixture_certificate(name,e)end;h._fixture_step({phase='ready',epoch=epoch,in_mission=true,now=time,ev={{name,e}}})end"
 s=s[:a]+fire+s[b:];s=s.replace(b'function h.mission() return {in_mission = true, epoch = epoch, now = time} end',b'')
 s=s.replace(b'frame, time = frame + 1, time + dt',b"frame,time=frame+1,time+dt;h._fixture_step({phase='ready',epoch=epoch,in_mission=true,now=time})")
 api=b"""enemy_reset=function()M.fixture_kill_base=M.state.metrics.kills;M.caption_runtime.cores[M.caption_runtime.active].reset(M.state,'test',true);M.killchains.reset('test')end,
 enemy_fire=function(hash,id,local_killer,credited,sem,avatar)
  h.fire('entity_killed',{type=hash,semantic_id=sem or('entity/v1/unresolved/'..hash),enemy=sem=='enemy/v1/illuminate/illuminate_attack_ship',entity_id=id,local_killer=local_killer,position={x=40,y=0,z=0},avatar=avatar,fixture_no_credit=credited==false})
 end,
 enemy_hit=function(hash,id)h.fire('entity_damaged',{type=hash,semantic_id='entity/v1/unresolved/'..hash,enemy=false,entity_id=id,local_attacker=true,damage=10,health=100});h.fire('player_hit',{local_player=true,hits=1})end,
 enemy_snapshot=function()local tags={};for _,r in ipairs(M.state.labels)do if type(r)=='table'then tags[#tags+1]=r.en end end;for _,r in ipairs(M.state.queue)do if type(r)=='table'then tags[#tags+1]=r.en end end;return {xp=M.state.xp,kills=M.state.metrics.kills-(M.fixture_kill_base or 0),count=M.state.count,tags=tags,hit=M.hit_render_status,chain=M.killchains.stats(),proof=M.embedded_runtime.proof_stats}end,
 """
 anchor=b'return {advance_dt=';assert s.count(anchor)==1;s=s.replace(anchor,b'return {'+api+b'advance_dt=')
 s=s.replace(b"phase='ready',epoch=epoch",b"phase='ready',player={_pl=1,peer='local-peer',is_local=true,entity=10,life='alive',position={_p=1,x=0,y=0,z=0}},epoch=epoch")
 inp['script']=s;inp['modules']=dict(inp['modules']);inp['modules']['test/actual_hub']=f.read(f.WORK/'hub070_public_fixture.lua');return inp,keys
