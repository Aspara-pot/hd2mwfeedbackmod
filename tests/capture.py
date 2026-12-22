from enemy_fixture import actual_inputs,t
from headshot import API
from capture_hook import HOOK
MATERIAL=r'''
local material105,writes105={},{}
G.material=function(gui,name)
 local k=tostring(gui)..'/'..name;local v=material105[k];if not v then v={gui=gui,name=name};material105[k]=v end;return v
end
sr.Material.set_vector4=function(m,k,v)writes105[#writes105+1]={gui=tostring(m.gui),name=m.name,k=k,v={v[1],v[2],v[3],v[4]}};m[k]={v[1],v[2],v[3],v[4]};return true end
'''
EXTRA=r'''capture105=function()
 local nodes={};for id,n in pairs(capture_nodes)do local move=capture_moves[n.gui]or{0,0};if n.p[3]==960 or n.p[3]==961 then nodes[#nodes+1]={id=id,name=n.name,gui=tostring(n.gui),x=n.p[1]+move[1],y=n.p[2]+move[2],w=n.s[1],h=n.s[2],a=n.c[1],r=n.c[2],g=n.c[3],b=n.c[4],z=n.p[3]}end end
 local rows
 if M.renderer.scan_metrics then for i=1,10 do local k,v=debug.getupvalue(M.renderer.scan_metrics,i);if k=='rows'then rows=v end end end
 local scans={}
 for key,item in pairs(rows or{})do local d=item.renderer;local count=0;for _ in pairs(d.scan_images or{})do count=count+1 end;scans[#scans+1]={text=key.display_text,gui=tostring(d.gui),status=d.status,images=count,groups=d.scan_image_groups,edge=d.scan_edge,alpha=d.scan_alpha,hybrid=d.scan_hybrid}end
 return {nodes=nodes,scans=scans,writes=writes105,theme=M.font_preset and {runtime=M.font_preset.runtime~=nil,failed=M.font_preset.runtime and M.font_preset.runtime.failed},xp=M.state.xp}
end,
'''
def create(style=1,vm='luajit',tier='1080p',package=None,lang='zh-CN',profile='COD20'):
 inp,ks=actual_inputs(lang,profile,tier,package=package);s=inp['script'];a=b"local M = assert(loadstring(source, '@mods/codex/cod20_kill_feedback'))()";assert s.count(a)==1;s=s.replace(a,(HOOK+MATERIAL).encode()+a);a=b'return {enemy_reset=';assert s.count(a)==1;s=s.replace(a,b'return {'+API.encode()+EXTRA.encode()+b'enemy_reset=');rt,api=t.create(vm,dict(inp,script=s),ks,style)
 t.call(api,'option',b'language',3);t.call(api,'option',b'killchains',False);t.call(api,'option',b'hit_sound',False);t.call(api,'advance_dt',60,.01);return rt,api
