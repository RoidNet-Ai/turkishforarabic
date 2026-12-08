import json,sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
pkg=sys.argv[1]
c=service_account.Credentials.from_service_account_file('play-sa.json',scopes=['https://www.googleapis.com/auth/androidpublisher'])
s=AuthorizedSession(c)
B=f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'
r=s.get(B+'/subscriptions'); print('SUBS',r.status_code)
if r.ok:
    for x in r.json().get('subscriptions',[]):
        for bp in x.get('basePlans',[]):
            print('SUB',x['productId'],bp['basePlanId'],bp.get('state'),bp.get('autoRenewingBasePlanType',{}).get('billingPeriodDuration'),json.dumps(bp.get('regionalConfigs',[])[:3]))
else: print(r.text[:400])
r=s.get(B+'/inappproducts'); print('INAPP',r.status_code)
if r.ok:
    for x in r.json().get('inappproduct',[]):
        print('INAPP',x['sku'],x.get('status'),json.dumps(x.get('defaultPrice')),json.dumps(x.get('prices',{}).get('TR')),json.dumps(x.get('prices',{}).get('US')))
else: print(r.text[:400])
