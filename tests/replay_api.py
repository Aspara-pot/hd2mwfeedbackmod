import io,json,zipfile
import run_mw as h, hd2_archive as ar, support as f
KEY=(ar.LUA_TYPE,ar.resource_hash('mods/codex/cod20_kill_feedback'))

EXTRA=r"""
local material_hits={};local xp_frames,row_frames=0,0
local ob,ou=G.bitmap,G.update_bitmap
function G.bitmap(g,name,p,s,c)
 material_hits[name]=(material_hits[name]or 0)+1
 assert(python_material(name),'missing material '..tostring(name))
 return ob(g,name,p,s,c)
end
function G.update_bitmap(g,id,name,p,s,c)
 material_hits[name]=(material_hits[name]or 0)+1
 assert(python_material(name),'missing material '..tostring(name))
 return ou(g,id,name,p,s,c)
end
"""
API=r"""
local function status()
 return {status=M.status,active=M.active,stopped=M.stopped,render_status=M.render_status,
  previewing=M.previewing,render_error=M.render_error,kills=M.state.metrics.kills,
  xp=M.state.xp,xp_display=M.state.xp_display,caption_rows=M.renderer.row_count,
  subtitle_nodes=M.renderer.subtitle_bitmap_nodes,materials=material_hits}
end
"""
def inputs(path,profile):
 inp=h.load_inputs(None,str(path))
 with zipfile.ZipFile(io.BytesIO(f.read(path)))as z:
  m=json.loads(z.read('manifest.json'));cross=0 if profile=='COD20'else 1
  includes=set(m['Options'][0]['SubOptions'][cross]['Include']+m['Options'][1]['SubOptions'][0]['Include'])
  keys=set()
  for name in z.namelist():
   if '.patch_'in name and not name.endswith(('.stream','.gpu_resources'))and name.split('/')[0]in includes:
    keys.update(ar.read_archive(z.read(name),z.read(name+'.gpu_resources')))
  member=profile+'/'+ar.ARCHIVE_NAME
  src=ar.read_archive(z.read(member),z.read(member+'.gpu_resources'))[KEY][0][8:]
 script=inp['script'].decode()
 script=script.replace("function sr.Application.can_get(kind) return kind == 'material' or kind == 'texture' end",'function sr.Application.can_get(kind,name)return python_can_get(kind,name)end')
 anchor="local M = assert(loadstring(source, '@mods/codex/cod20_kill_feedback'))()"
 assert script.count(anchor)==1;script=script.replace(anchor,EXTRA+'\n'+anchor)
 anchor='return {step = step, warmup = warmup, begin_observation = begin_observation,'
 replacement=API+"\nreturn {state=status,advance=function(n)for i=1,n do update(1/120);if observe then record_frame()end end end,option=option,preview=function(key)option('preview_'..key,true)end,step=step,warmup=warmup,begin_observation=begin_observation,"
 assert script.count(anchor)==1;script=script.replace(anchor,replacement)
 if profile=='Original':
  old="assert(M.package_hit_feedback and M.effective_config.hit_effect and\n    M.hitmarker_style == style and M.effective_config.hitmarker_fps == cap)"
  assert old in script;script=script.replace(old,"assert(not M.package_hit_feedback,'expected native crosshair')")
  script=script.replace('assert(opts.options[id] and opts.change(id, value), key)','if opts.options[id]then assert(opts.change(id,value),key)end')
  script=script.replace('assert(M.live_hits_available and M.live_kills_available,','assert(M.live_kills_available,')
  script=script.replace('pairs(M.hit_style.state[style].metrics)','pairs((M.hit_style and M.hit_style.state and M.hit_style.state[style] and M.hit_style.state[style].metrics)or{})')
 return dict(inp,source=src,script=script.encode()),keys

def create(vm,inp,keys,style,deny=False):
 rt=h.make_runtime(vm,inp)
 def available(kind,name):
  kind=kind.decode()if isinstance(kind,bytes)else kind
  if not isinstance(name,bytes):return False
  k=0xeac0b497876adedf if kind=='material'else 0xcd4238c6a0c69e32 if kind=='texture'else None
  return k is not None and(k,ar.resource_hash(name.decode()))in keys
 rt.globals()[b'python_can_get']=available
 rt.globals()[b'python_material']=lambda name:available(b'material',name)
 api=rt.execute(inp['script'],inp['source'],b'',b'256',b'1',b'0',inp['options'],style,1920,1080,120,True,b'killstorm',b'10',b'0',b'1'if deny else b'0')
 return rt,api

def obj(x):return h.from_lua(x)
def call(api,k,*args):return api[k.encode()](*args)
