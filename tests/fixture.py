import support as f, replay_api as t,zipfile,io
from fix_observation import fix_observation
from support import PROFILE,STATIC,ALIASES,SHARED_MEMBER
MOCK=r"""
local audio_uploads,audio_events={},{}
opts.api.provider='MDL'
MDL3.audio={api=2,
 define_format=function(ns,fmt)return true end,pool=function(ns,cfg)return true end,
 upload=function(ns,key,payload)audio_uploads[ns..'/'..key]=payload;return true end,
 ready=function(ns,key)return audio_uploads[ns..'/'..key]~=nil end,
 play=function(ns,key,options)assert(audio_uploads[ns..'/'..key],'unuploaded audio');audio_events[#audio_events+1]={ns=ns,key=key,role=options.role,volume=options.volume};return true end,
 stop=function()return true end,release=function(ns)for k in pairs(audio_uploads)do if k:sub(1,#ns+1)==ns..'/'then audio_uploads[k]=nil end end;return true end,state=function()return 'ready'end}
"""
API=r"""return {advance_dt=function(n,dt)for i=1,n do update(dt)end end,chain_reset=function()return M.killchains.reset('test')end,gain_slider=function()local o=opts.options['cod20_feedback.armor_hit_gain_db'];return {min=o.min,max=o.max,step=o.step,default=o.default,value=opts.api.get(o.id),owner=o.group.owner,mod_id=o.group.mod_id}end,chain_push=function(n,kind)for i=1,n do M.killchains.push(kind or'normal',{entity_id=80000+i,mission='queue-test',frame=1})end end,chain_stats=function()return M.killchains.stats()end,chain_snapshot=function()local a={};for _,b in ipairs(M.killchains.batches)do for _,v in ipairs(b.icons)do a[#a+1]={kind=v.kind,born=b.born,x=v.cx,y=v.cy,scale=v.scale,alpha=v.alpha,queue_position=v.queue_position,queue_velocity=v.queue_velocity}end end;return a end,enable_diag=function()M.diag.enable()end,diag_report=function()return M.diag.report()end,menu_rows=function()
 local out={};for _,g in ipairs(opts.order)do for _,o in ipairs(g.order)do
 out[#out+1]={id=o.id,mod_id=g.mod_id,owner=g.owner,mod=opts.title(g),label=opts.label(o),choices=o.choices}end end;return out end,
 appearance_option=function(k,v)if k=='font_preset'and opts.options['cod20_appearance.font_color_preset']then k='font_color_preset';v=v==8 and 1 or v+1 end;assert(opts.change('cod20_appearance.'..k,v),k)end,
 appearance_state=function()return {font=M.font_preset~=nil,runtime=M.font_preset and M.font_preset.runtime~=nil}end,
 config=function()return M.effective_config end,
 audio_events=function()return audio_events end,clear_audio=function()for i=#audio_events,1,-1 do audio_events[i]=nil end end,
 uploads=function()return audio_uploads end,
 proof_hit=function(kind)
  local id=99000;local heavy=kind=='heavy'or kind=='heavy_many';local typehash=heavy and '1A7FCDFF98C664B0'or kind=='nest'and '3224EADA9C131578'or'8FF0A839830A7692'
  h.fire('entity_damaged',{entity_id=id,enemy=true,local_attacker=true,snapshot_proof=true,health=100,damage=10,type=typehash,semantic_id=heavy and 'enemy/v1/terminids/charger'or'enemy/v1/terminids/scavenger_base',mission=epoch})
  if kind~='damage_only'then h.fire('player_hit',{local_player=true,hits=kind=='heavy_many'and 4 or 1,mission=epoch})end
 end,
 unproven=function()h.fire('player_hit',{local_player=true,hits=1,mission=epoch,heavy=true})end,
 dot=function()local c=M.effective_config;M.caption_runtime.cores[M.caption_runtime.active].hit(M.state,{local_player=true,hits=1},c,true,true)end,
 kill_audio=function(number)local c=M.effective_config;M.caption_runtime.cores[M.caption_runtime.active].kill(M.state,{local_killer=true,entity_id=99800+number,mission='test'},c,{tier=number==8 and'heavy'or'light',score=50,sound=number,tags={}})end,
 part_audio=function()local c=M.effective_config;M.caption_runtime.cores[M.caption_runtime.active].destroy(M.state,{local_killer=true,entity_id=99777,mission='test'},c,{attacker=false})end,
 reset_audio_state=function()M.caption_runtime.cores[M.caption_runtime.active].reset(M.state,'test',true);M.hit_validation.reset(M.hit_validation_state or {},true)end,
 state=status,advance="""
# Do not use reset_audio_state: production exposes validation state privately; live proof events are consumed normally.
def inputs(lang='zh-CN',profile='COD20',tier='1080p',package=None,updated=True,variant='sources',bound=False):
 p=package;inp,keys=t.inputs(p,profile);inp=dict(inp)
 with zipfile.ZipFile(io.BytesIO(f.read(p)))as zz:
  if SHARED_MEMBER in zz.namelist():
   pool=t.ar.read_archive(zz.read(SHARED_MEMBER),zz.read(SHARED_MEMBER+'.gpu_resources'));extra={name:pool[t.ar.LUA_TYPE,t.ar.resource_hash(name)][0][8:]for name in(STATIC,ALIASES)}
 inp['modules']=dict(inp['modules']);inp['modules'].update(extra)
 with zipfile.ZipFile(io.BytesIO(f.read(p)))as z:
  m='Bitmap'+tier+'/9ba626afa44a3aa3.patch_14';pool=t.ar.read_archive(z.read(m),z.read(m+'.gpu_resources'));
  inp['modules']=dict(inp['modules']);inp['modules'][PROFILE]=pool[t.ar.LUA_TYPE,t.ar.resource_hash(PROFILE)][0][8:];keys.update(pool)
 DATA='mods/codex/mw_headshot_data_v0497/data'
 if (t.ar.LUA_TYPE,t.ar.resource_hash(DATA))in pool:
  inp['modules'][DATA]=pool[t.ar.LUA_TYPE,t.ar.resource_hash(DATA)][0][8:]
 script=fix_observation(inp['script']).replace(b"option('mask_clarity', 75)",b"assert(not opts.options['cod20_feedback.mask_clarity'])")
 script=script.replace(b"if z >= 700 and z <= 760 then return 'chain' end",b"if (z >= 700 and z <= 760)or(z >= 600 and z <= 640)then return 'chain'end")
 anchor=b"local M = assert(loadstring(source, '@mods/codex/cod20_kill_feedback'))()";assert script.count(anchor)==1;script=script.replace(anchor,MOCK.encode()+b'\n'+anchor)
 anchor=b'return {state=status,advance=';assert script.count(anchor)==1;script=script.replace(anchor,API.encode());inp['script']=script;return inp,keys
