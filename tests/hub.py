SETUP=r"""
local h=require('test/actual_hub');h.epoch=1;h.entries={};h.fixture_total=0;h.fixture_seen={}
local function deliver(events)
 local status={};for _,n in ipairs{'entity_killed','entity_damaged','player_hit','player_kill_credited','entity_died','mission_started','mission_ended','entity_spawned','explosion','bughole_destroyed'}do status[n]={status='active'}end
 h._fixture_step({phase='ready',epoch=h.epoch,in_mission=true,now=events[1]and events[1][2].time or 0,status=status,
  player={_pl=1,peer='local-peer',is_local=true,entity=10,life='alive',position={_p=1,x=0,y=0,z=0}},ev=events})
end
deliver({})
function h.fixture_certificate(name,e)
 if not((name=='entity_killed'or name=='entity_died'and e.semantic_id=='enemy/v1/terminids/impaler')and e.local_killer==true and e.avatar~=true and e.entity_id~=nil)then return end
 local key=tostring(e.mission or h.epoch)..'/'..e.entity_id;if h.fixture_seen[key]then return end;h.fixture_seen[key]=true;h.fixture_total=h.fixture_total+1
 deliver({{'player_kill_credited',{event='player_kill_credited',local_player=true,kills=1,total=h.fixture_total,mission=e.mission or h.epoch,time=e.time or 10,frame=e.frame or 1}}})
end
function h.fire(name,e)
 e.event=name;e.mission=e.mission or h.epoch;e.time=e.time or 10;e.frame=e.frame or 1
 h.fixture_certificate(name,e);deliver({{name,e}})
end
"""
