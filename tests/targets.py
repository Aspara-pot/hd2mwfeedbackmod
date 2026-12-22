import replay_api as t
def lua(rt,v):
 if isinstance(v,dict):return rt.table_from({k.encode()if isinstance(k,str)else k:lua(rt,b)for k,b in v.items()})
 if isinstance(v,list):return rt.table_from([lua(rt,x)for x in v])
 return v.encode()if isinstance(v,str)else v

def fire(rt,api,name,e):t.call(api,'fixture_fire',name.encode(),lua(rt,e))
