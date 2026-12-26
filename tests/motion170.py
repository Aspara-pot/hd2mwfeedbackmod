import support as f,json,itertools,sys,zipfile,io,events as n,hd2_archive as ar
from events import t,probe,fire,entity,seq
from support import PROFILE,STATIC,TIERS
from package_checks import inspect_archive
def layer(z,m):return inspect_archive(*(z.read(m+e)for e in ('','.gpu_resources','.stream')))
sk=ar.LUA_TYPE,ar.resource_hash(STATIC)
n.d.EXTRA="""snap149=function()local out={};for _,b in ipairs(M.killchains.batches)do for _,i in ipairs(b.icons)do out[#out+1]=i.kind end end;return {icons=out,stats=M.installations.stats,marks=(M.hit_style and M.hit_style.state[M.hit_style.active] or M.hit_state).metrics} end,
"""+n.d.EXTRA
base=n.d.actual_inputs
def selected(lang,pr,tier,package):
 inp,keys=base(lang,pr,tier,package=package)
 with zipfile.ZipFile(io.BytesIO(f.read(package))) as z:
  option=json.loads(z.read('manifest.json'))['Options'][0]['SubOptions'][profile_idx]
  assert pr in option['Include'] and 'SharedData95' in option['Include']
  name=f.SHARED_MEMBER
  r=layer(z,name);keys=set(keys);keys.update(r);inp=dict(inp);inp['modules']=dict(inp['modules']);inp['modules'][STATIC]=r[sk][0][8:]
 return inp,keys
n.d.actual_inputs=selected
DRAWS=r"""draw_text105=function(text,n)
 local row={id=n,text=text,en=text,count=1,y=0,scale=1,alpha=1,pulse=0,flash=0,scan_alpha=1,reveal=1,bloom=0}
 return M.renderer.present({rows={row}},M.effective_config,.04)
end,
all_text105=function()
 local core=M.caption_runtime.cores[M.caption_runtime.active];local rules
 for i=1,20 do local k,v=debug.getupvalue(core.label_text,i);if k=='R'then rules=v;break end end
 local list={};for en in pairs(rules.labels or{})do for lang=1,3 do list[#list+1]=core.label_text(en,lang)end end
 for _,en in ipairs{'HEADSHOT','LOW BLOW','BUNKER BUSTER','KINGSLAYER','10X MULTI-KILL'}do for lang=1,3 do list[#list+1]=core.label_text(en,lang)..' X2'end end
 return list
end,
"""

n.d.EXTRA=DRAWS+'''cap168=function()
 local out={};for _,v in pairs(capture_nodes)do if v.c[1]>0 then local k=v.name or 'RECT';local id=tostring(v.p[3])..'/'..k;out[id]=(out[id]or 0)+1 end end;return out end,
'''+n.d.EXTRA

rows=[]
for tier,profile_idx in itertools.product(TIERS,[0,1]):
 lang='en'if profile_idx else 'zh-CN'
 rt,a=n.create(lang,'Original' if profile_idx else 'COD20','lua51' if profile_idx else 'luajit',1,tier)
 def step(k):t.call(a,'advance_dt',k,.01)
 def cap():return t.obj(t.call(a,'cap168'))
 def sample(k):
  step(k);v=cap()
  return [sum(num for name,num in v.items()if name.startswith(str(z)+'/mods/codex/mw20_shadow170/')) for z in (948,949)]
 t.call(a,'option',b'caption_style',1);step(10)
 for custom in (False,True):
  t.call(a,'appearance_option',b'enabled',custom);step(5)
  t.call(a,'preview',b'construction')
  v=[sample(i) for i in (12,17,47)]
  t.call(a,'preview',b'heavy')
  v.extend(sample(i) for i in (6,84,145,80))
  print(tier,lang,custom,v,flush=True)
  assert v[0][0]==v[1][0]==0 and v[2][0]==5 and v[2][1]>0 and v[3][0]==0 and v[4][0]>0 and v[-1]==[0,0],v
  t.call(a,'preview',b'stop');step(15)
  # Compare motion at the same age after feedback starts, including the
  # settlement frame. Bound the extra wait independently at 10 ms per step.
  base_kills=n.fresh(a);n.dead(rt,a,'1A7FCDFF98C664B0',711)
  elapsed=0
  while n.probe(a)['kills']==base_kills and elapsed<7:
   step(1);elapsed+=1
  assert n.probe(a)['kills']==base_kills+1
  u=[sample(i)for i in (22-int(elapsed>0),58,170,65)]
  assert u[0][0]==0 and u[1][0]==5 and u[1][1]>0 and u[-1]==[0,0],u
  rows.append([tier,lang,custom,v,u])
  n.fresh(a)
 n.checked(rt)

