import support as f,replay_api as t
from lupa.lua51 import LuaRuntime
catrt=LuaRuntime();cat=catrt.execute(next(l for l in f.read(f.WORK/'mdl-hub.lua').decode().splitlines()if l.startswith('return {["entities"]')))
CAT={h:dict(e)for h,e in cat['entities'].items()}
API=r"""fixture_fire=function(n,e)h.fire(n,e)end,
 probe=function()
  local core=M.caption_runtime.cores[M.caption_runtime.active];local frame=core.frame(M.state,M.effective_config);local tags={};for _,r in ipairs(M.state.labels)do tags[#tags+1]=r.en end;for _,r in ipairs(M.state.queue)do if type(r)=='table'then tags[#tags+1]=r.en end end
  local groups={};for i=M.state.xp_head or 1,#M.state.xp_pending do local p=M.state.xp_pending[i];if type(p)=='number'then groups[#groups+1]=p end end
  local marks=0;for _ in pairs(M.hit_validation.head_marks)do marks=marks+1 end
  return {xp=M.state.xp,count=M.state.count,kills=M.state.metrics.kills,display=M.state.display_xp,steps=M.state.metrics.xp_steps or 0,visual_steps=M.state.visual_steps or{},tags=tags,pending=groups,marks=marks,score=M.renderer.score_visual,rows=frame.rows,frame_xp=frame.xp,chain=M.killchains.stats(),materials=material_hits,last_kill=M.state.last_kill}
 end,
 trace=function(n,dt)
  local rows={};for i=1,n do update(dt);local core=M.caption_runtime.cores[M.caption_runtime.active];local f=core.frame(M.state,M.effective_config);local v=M.renderer.score_visual;rows[#rows+1]={t=i*dt,display=M.state.display_xp,text=f.xp and f.xp.text,scale=f.xp and f.xp.scale,bottom=v and v.bottom,switches=v and v.switches,pending=v and v.pending}end;return rows
 end,
 reset_combat=function()
  local core=M.caption_runtime.cores[M.caption_runtime.active];core.reset(M.state,'test',true);M.hit_validation.reset_for_test=nil;M.killchains.reset('test');M.fixture_kill_base=M.state.metrics.kills
 end,
 """
def probe(a):return t.obj(t.call(a,'probe'))
def seq(v):return list(v.values())if isinstance(v,dict)else v
