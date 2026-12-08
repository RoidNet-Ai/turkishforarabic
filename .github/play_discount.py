import json,sys,copy
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
pkg=sys.argv[1]; ys=float(sys.argv[2]); ls=float(sys.argv[3])  # scale factors
c=service_account.Credentials.from_service_account_file('play-sa.json',scopes=['https://www.googleapis.com/auth/androidpublisher'])
s=AuthorizedSession(c)
B=f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'
def sc(p,f):
    v=int(p.get('units','0'))+p.get('nanos',0)/1e9
    cur=p['currencyCode']; v*=f
    if cur in('USD','EUR'): v=round(v)-0.01 if v>=10 else round(v,2)
    else: v=round(v)
    u=int(v); n=int(round((v-u)*1e9))
    q={'currencyCode':cur,'units':str(u)}
    if n: q['nanos']=n
    return q
r=s.get(B+'/subscriptions/'+pkg+'.pro_yearly'); r.raise_for_status(); y=r.json()
pid=pkg+'.pro_yrdisc'
bp=y['basePlans'][0]; bp['basePlanId']='yearly'; bp.pop('state',None)
for rc in bp['regionalConfigs']: rc['price']=sc(rc['price'],ys)
o=bp['otherRegionsConfig']; o['usdPrice']=sc(o['usdPrice'],ys); o['eurPrice']=sc(o['eurPrice'],ys)
y['productId']=pid; y['listings'][0]['title']='Pro Yearly (Special Offer)'
print('YDISC prices',[rc['price'] for rc in bp['regionalConfigs']],o)
r=s.post(B+'/subscriptions?productId='+pid+'&regionsVersion.version=2026/01',json=y); print('CREATE_SUB',r.status_code,r.text[:500])
if r.ok:
    r=s.post(B+f'/subscriptions/{pid}/basePlans/yearly:activate',json={}); print('ACTIVATE_SUB',r.status_code,r.text[:300])
