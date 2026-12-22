import capture as d
from headshot import CAT,probe,seq,t
from targets import fire
from support import stage
VOX='BC242702FB46B7E7';DROP='98152772A72F7838';SCOUT='9076EEED17FCEE35';GUN='282EB766C1FFA6A1'
d.EXTRA=r"""fresh106=function()epoch=epoch+1;h.fixture_total=0;h.fixture_seen={};h.fire('mission_started',{});for i=1,40 do update(.01)end end,
stat106=function(n,total)h.fire('player_kill_credited',{local_player=true,kills=n,total=total,fixture_no_credit=true})end,
state106=function()local s=M.hit_style.state[M.hit_style.active];return {marker=s.marker~=nil,hit=s.metrics,proof=M.embedded_runtime.proof_stats,stopped=M.stopped,active=M.active}end,
"""+d.EXTRA

def entity(h,id,**kw):
 c=CAT.get(h,{})
 e=dict(type=h,entity_id=id,semantic_id=c.get('id','entity/v1/unresolved/'+h),enemy=c.get('kill',False),kind=c.get('kind'),faction=c.get('faction'),local_attacker=True,attacker_peer='local-peer',fixture_no_credit=True)
 e.update(kw);return e

def create(lang,profile,vm,style,tier='1080p',baseline=False):
 rt,a=d.create(style,vm,tier,stage(lang),lang,profile)
 for k,v in [('language',3 if lang=='zh-CN'else 1),('hit_sound',True),('kill_sound',True),('killchains',True)]:t.call(a,'option',k.encode(),v)
 t.call(a,'advance_dt',20,.01);return rt,a

def fresh(a):
 t.call(a,'fresh106');t.call(a,'clear_audio');return probe(a)['kills']
def stat(a,n=1,total=1):t.call(a,'stat106',n,total)
def sounds(a):return seq(t.obj(t.call(a,'audio_events')))
def tags(a):return seq(probe(a)['tags'])
def dead(rt,a,h,id,credit=True,**kw):
 e=entity(h,id,local_killer=True,killer_peer='local-peer',observed='dead_state',position=dict(x=40,y=0,z=0));e.update(kw)
 if credit:stat(a)
 fire(rt,a,'entity_killed',e);return e

def checked(rt):assert rt.execute(b'for _,s in ipairs(HD2Data.subscriptions())do assert(s.failures==0)end;return true')
