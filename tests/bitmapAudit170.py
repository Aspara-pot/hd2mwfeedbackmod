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
for j,(tier,style,profile_idx) in enumerate(itertools.product(TIERS,[2,1],[0,1])):
 lang='en' if profile_idx else 'zh-CN';pr='Original' if profile_idx else 'COD20'
 rt,a=n.create(lang,pr,'lua51' if profile_idx else 'luajit',style,tier)
 def step(k):t.call(a,'advance_dt',k,.01)
 def cap():return t.obj(t.call(a,'cap168'))
 def ap(k,v):t.call(a,'appearance_option',k.encode(),v);step(5)
 def click(k):t.call(a,'preview',k.encode());step(26)
 t.call(a,'option',b'caption_style',style);step(10)
 texts=sorted(set(seq(t.obj(t.call(a,'all_text105')))+['破坏','破壞','NEUTRALIZED','进攻者','進攻者','ATTACKER']))
 data=dict(tier=tier,style=style,flag=0,lang=lang,groups=[],icons=[])
 for enabled in (False,True):
  ap('enabled',enabled)
  bad=[];rect=[];samples={}
  for i,txt in enumerate(texts):
   t.call(a,'draw_text105',txt.encode(),i+1);v=cap()
   shadows=sum(vv for kk,vv in v.items() if kk.startswith('949/mods/codex/mw20_shadow170/'))
   if style==1:assert shadows and shadows==sum(vv for kk,vv in v.items() if kk.startswith('960/')),(txt,v)
   else:assert not shadows
   if not any('RECT'not in k for k in v):bad.append(txt)
   if any('RECT'in k for k in v):rect.append(txt)
   if txt in ['破坏','进攻者','ATTACKER','NEUTRALIZED','爆头']:samples[txt]=v
  data['groups'].append(dict(total=len(texts),enabled=enabled,bad=bad,rect=rect,samples=samples))
  print(tier,style,lang,enabled,len(texts),len(bad),len(rect),bad[:4],flush=True)
 # The removed white-core preset must be unavailable to new selections.
 try:ap('chain_mode',3)
 except Exception as exc:
  assert 'chain_mode' in str(exc),exc
 else:raise AssertionError('retired KillChains mode is still selectable')
 for mode in (1,2):
  ap('chain_mode',mode)
  for k in ['construction','turret','heavy_headshot']:
   click(k);v=cap();data['icons'].append([mode,k,v]);click('stop')
 n.checked(rt);rows.append(data)
