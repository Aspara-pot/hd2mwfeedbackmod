HOOK=r'''
local capture_nodes,capture_moves={},{}
local function copy2(t)return {t[1],t[2],t[3],t[4]}end
local function save(id,gui,name,p,s,c)
 capture_nodes[id]={gui=gui,name=name,p=copy2(p),s=copy2(s),c=copy2(c)}
end
for _,kind in ipairs({'bitmap','rect'})do
 local create,revise,erase=G[kind],G['update_'..kind],G['destroy_'..kind]
 if kind=='bitmap'then
  G.bitmap=function(gui,name,p,s,c)local id=create(gui,name,p,s,c);save(id,gui,name,p,s,c);return id end
  G.update_bitmap=function(gui,id,name,p,s,c)save(id,gui,name,p,s,c);return revise(gui,id,name,p,s,c)end
 else
  G.rect=function(gui,p,s,c)local id=create(gui,p,s,c);save(id,gui,nil,p,s,c);return id end
  G.update_rect=function(gui,id,p,s,c)save(id,gui,nil,p,s,c);return revise(gui,id,p,s,c)end
 end
 G['destroy_'..kind]=function(gui,id)capture_nodes[id]=nil;return erase(gui,id)end
end
local old_move=G.move
G.move=function(gui,x,y,...)capture_moves[gui]={x,y};return old_move(gui,x,y,...)end
local old_destroy=sr.World.destroy_gui
sr.World.destroy_gui=function(w,gui)
 for id,n in pairs(capture_nodes)do if n.gui==gui then capture_nodes[id]=nil end end
 capture_moves[gui]=nil;return old_destroy(w,gui)
end
'''