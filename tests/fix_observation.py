def fix_observation(script):
 # The old harness assigned roles=true while not observing, causing later updates
 # to fail in its own counters after warmup. Keep real lifecycle state at all times.
 a=script.index(b'local function create(gui, kind, z, c)');b=script.index(b'function G.rect',a)
 new=b"""local function create(gui,kind,z,c)
 serial=serial+1;local layer=layer_for(z);roles[serial]=layer;owners[serial]=gui
 note(serial,layer,c[1]>0);count(kind..'_create',layer,true);return serial
end
local function revise(kind,id,c)
 local layer=assert(roles[id],'unknown GUI id');note(id,layer,c[1]>0);count(kind..'_update',layer,true);return true
end
local function erase(kind,id)
 local layer=assert(roles[id],'unknown GUI id');note(id,layer,false);count(kind..'_destroy',layer,true)
 roles[id],owners[id]=nil,nil;return true
end
"""
 script=script[:a]+new+script[b:]
 script=script.replace(b'if observe then note(id, roles[id], false) end',b'note(id,roles[id],false)')
 return script
