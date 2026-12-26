"""Exercise the real caption frame and simulated Hub death/credit paths."""
API = """rows176=function()
 local core=M.caption_runtime.cores[M.caption_runtime.active]
 local f=core.frame(M.state,M.effective_config,{rows={}})
 local out={}
 for i,q in ipairs(f.rows)do
  out[q.en]={i=i,count=q.count,y=q.y,base=q.id.y,born=q.id.born,scale=q.scale,scan=q.reveal,bloom=q.bloom}
 end
 return out
end,
construct176=function(i)
 local core=M.caption_runtime.cores[M.caption_runtime.active]
 core.installation(M.state,{installation=true,installation_kind='enemy_turret',objects=1,points=100,mission='test',entity_id=i,local_killer=true},M.effective_config)
end,
"""

def check(n,rt,a,style):
    t=n.t
    def step(i):t.call(a,'advance_dt',i,.01)
    def rows():return t.obj(t.call(a,'rows176'))
    for key in ('HEADSHOT','ATTACKER'):
        n.fresh(a)
        for i in range(3):
            if key=='HEADSHOT':t.call(a,'mix_event',b'head',i)
            else:t.call(a,'construct176',900+i)
            step(6)
            v=rows()[key]
            assert v['count']==i+1 and v['i']==1
            if i:assert v['born']==born
            born=v['born']
            if style==1:assert 0<v['scan']<.4 and v['bloom']>.8 and v['base']==v['y']
            else:assert abs(v['scale']-48/26)<.001 and v['base']==0
            step(34)
            v=rows()[key]
            assert v.get('scan',1)==1 and v['scale']==1
    # Source-agnostic victim proof. Held item and explosions cannot authorize a kill.
    count=0
    for h,xp in [('8FF0A839830A7692',50),('36AA99CCE5E60146',100),('1A7FCDFF98C664B0',200)]:
        for mode in ('direct','splash','late','early','mirror','mirror_early','missing_peer','foreign','anonymous','missing_stat','duplicate'):
            before=n.fresh(a)
            if mode not in ('missing_stat','late'):n.stat(a)
            if mode in ('early','mirror_early'):step(38)
            if mode in ('splash','anonymous'):
                n.fire(rt,a,'explosion',dict(name='support_weapon/cqc20_breaching_hammer/ability',position=dict(x=2,y=0,z=0),creditor_peer='local-peer',local_owner=True))
            ev=n.entity(h,951,local_killer=mode!='anonymous',observed='dead_state',
                        position=dict(x=2,y=0,z=0),killer_entity=901 if mode in ('splash','anonymous') else 10)
            if mode not in ('missing_peer','anonymous'):ev['killer_peer']='other' if mode=='foreign' else 'local-peer'
            name='entity_died' if mode in ('mirror','mirror_early','missing_peer','anonymous') else 'entity_killed'
            n.fire(rt,a,name,ev)
            if mode=='duplicate':
                n.fire(rt,a,'entity_died',ev)
                n.fire(rt,a,name,ev)
            if mode=='late':step(38);n.stat(a)
            step(90)
            s=n.probe(a)
            typed=mode not in ('foreign','anonymous','missing_stat')
            assert ('POINT BLANK' in n.tags(a))==typed,(mode,h,s['tags'])
            expected=int(mode!='missing_stat')
            assert s['xp']==(xp if typed else 50*expected),(mode,h,s['xp'])
            assert s['kills']-before==expected
            if typed and xp==200:
                step(160)
                keys=sorted(int(v['key']) for v in n.sounds(a))
                assert keys in ([40,43,49],[40,45,49]),(h,mode,keys)
            else:
                assert len(n.sounds(a))==expected
            if typed:assert s['chain']['total']==1
            count+=1
    n.checked(rt)
    return count
