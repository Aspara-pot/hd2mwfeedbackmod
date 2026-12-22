
local source,logdir,limit,custom,no_update=...
local forbidden_count=0;local original_require=require
require=function(name)if name=='ffi'or name=='jit'or name=='bit'or name=='jit.util'then forbidden_count=forbidden_count+1;error('forbidden runtime module '..name)end;return original_require(name)end
io.open=function()return nil,'offline IO disabled'end
local optional=select(9,...)
if optional=='1' then package.preload['mods/codex/cod20_hide_native_counter_option']=function()return true end end
local classic=source:find("M.caption_style='COD16 r32'",1,true)~=nil
limit=tonumber(limit)or 32
custom=custom=='1';no_update=no_update=='1'
local callbacks,changes,values,registered={},{},{},{}
values['cod20_feedback.hit_effect']=custom;values['cod20_feedback.kill_effect']=true
values['cod20_feedback.hit_sound']=false;values['cod20_feedback.kill_sound']=true
values['cod20_feedback.hit_volume']=0;values['cod20_feedback.kill_volume']=50;values['cod20_feedback.dot_volume']=0
local MOM={max_options=limit}
function MOM.register_option(id,spec)
 if #registered>=limit then return false,'max_options '..limit end
 registered[#registered+1]=id;if values[id]==nil then values[id]=spec.default end;return true
end
function MOM.on_change(id,fn)changes[id]=fn;return true end
function MOM.get(id)return values[id]end
function MOM.set(id,v)values[id]=v;return true end
_G.ModOptionsMenu=MOM
local live,nextid={},0;local fail_destroy=false
local function vector(x,y,z)return{x=x,y=y,z=z,[1]=x,[2]=y,[3]=z}end
local function color(a,r,g,b)return{a,r,g,b}end
local Gui={resolution=function()return 1920,1080 end}
function Gui.triangle(_,a,b,c,l,col)assert((b[1]-a[1])*(c[3]-a[3])-(b[3]-a[3])*(c[1]-a[1])>0,'GUI triangle winding');nextid=nextid+1;live[nextid]={a,b,c,l,col};return nextid end
if not no_update then function Gui.update_triangle(...)error('r85 must never invoke native update_triangle')end end
function Gui.destroy_triangle(_,id)if fail_destroy then return false end;assert(live[id]);live[id]=nil;return true end
local function live_count()local n=0;for _ in pairs(live)do n=n+1 end;return n end
local function retained(name)
 Gui[name]=function(_,...)if name:match('^destroy')then return true end;if name:match('^update')then return true end;nextid=nextid+1;return nextid end
end
for _,n in ipairs{'rect','update_rect','destroy_rect','bitmap','update_bitmap','destroy_bitmap','text','update_text','destroy_text'}do retained(n)end
local gui_serial=0;function Gui.move()return true end
local main,ui='mission-world','ui-world';local worlds={game=main,hud=ui};local sr={Gui=Gui,Vector2=vector,Vector3=vector,Color=color,
 Script={temp_count=function()return 0 end,set_temp_count=function()end},
 Application={main_world=function()return main end,worlds=function()return worlds end},
 World={create_screen_gui=function(w)assert(w==ui,'payload GUI must target non-main UI world');gui_serial=gui_serial+1;return'g'..gui_serial end,destroy_gui=function()return true end},
 Material={},Quaternion={}}
local chain_logs={}
_G.stingray=sr;_G.CowboyBingusModLoader={log_directory=logdir,killchains_report=function(line)chain_logs[#chain_logs+1]=line end};local base_update=function()end;_G.update=base_update
