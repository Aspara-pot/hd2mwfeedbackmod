def scenario(inp,mode):
 inp=dict(inp);s=inp['script']
 old=b"create_screen_gui=function(w)assert(w==ui,'payload GUI must target non-main UI world');gui_serial=gui_serial+1;return'g'..gui_serial end"
 new=b"create_screen_gui=function(w)local listed=false;for _,v in pairs(worlds)do if v==w then listed=true end end;assert(listed,'unlisted GUI world');if TEST_MODE=='mixed'then assert(w==ui,'UI world priority lost')else assert(w==main,'main-only target mismatch')end;gui_serial=gui_serial+1;return'g'..gui_serial end"
 assert s.count(old)==1;s=s.replace(old,new)
 anchor=b'local main,ui=\'mission-world\',\'ui-world\';local worlds={game=main,hud=ui};'
 assert s.count(anchor)==1
 suffix=b"worlds={game=main};"if mode=='main-only'else b''
 s=s.replace(anchor,b'local TEST_MODE='+repr(mode).encode()+b';'+anchor+suffix)
 inp['script']=s;return inp
