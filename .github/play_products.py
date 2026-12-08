import json,sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
pkg=sys.argv[1]
c=service_account.Credentials.from_service_account_file('play-sa.json',scopes=['https://www.googleapis.com/auth/androidpublisher'])
s=AuthorizedSession(c)
B=f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'
r=s.get(B+'/subscriptions/'+pkg+'.pro_yearly'); print('YEARLY',r.status_code); print('JSON',json.dumps(r.json())[:3500])
r=s.get(B+'/oneTimeProducts'); print('OTP',r.status_code); print('JSON',json.dumps(r.json())[:3500])
