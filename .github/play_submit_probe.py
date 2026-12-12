import json,sys
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
pkg='com.roidnet.turkishforarabic'
mode=sys.argv[1] if len(sys.argv)>1 else 'probe'
c=service_account.Credentials.from_service_account_file('play-sa.json',scopes=['https://www.googleapis.com/auth/androidpublisher'])
s=AuthorizedSession(c)
B=f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'
def show(label,r):
    print(label,r.status_code)
    try:
        print(json.dumps(r.json(),ensure_ascii=False)[:4000])
    except Exception:
        print(r.text[:2000])
if mode=='datasafety':
    csv=open('store/data_safety.csv',encoding='utf-8').read()
    show('DATASAFETY_POST',s.post(B+'/dataSafety',json={'safetyLabels':csv}))
elif mode=='commit':
    e=s.post(B+'/edits',json={}); show('EDIT',e)
    eid=e.json()['id']
    show('COMMIT_SEND_FOR_REVIEW',s.post(B+f'/edits/{eid}:commit',params={'changesNotSentForReview':'false'}))

elif mode=='notes':
    e=s.post(B+'/edits',json={}); show('EDIT',e)
    eid=e.json()['id']
    tr=s.get(B+f'/edits/{eid}/tracks/production'); show('TRACK_BEFORE',tr)
    rel=tr.json()['releases'][0]
    notes=[]
    for lang in ['ar','en-US','tr-TR']:
        text=open(f'fastlane/metadata/android/{lang}/changelogs/default.txt',encoding='utf-8').read()
        notes.append({'language':lang,'text':text})
    body={'track':'production','releases':[{'name':rel['name'],'versionCodes':rel['versionCodes'],'status':rel['status'],'releaseNotes':notes}]}
    show('TRACK_PUT',s.put(B+f'/edits/{eid}/tracks/production',json=body))
    show('VALIDATE',s.post(B+f'/edits/{eid}:validate'))
    show('COMMIT_SEND_FOR_REVIEW',s.post(B+f'/edits/{eid}:commit',params={'changesNotSentForReview':'false'}))
else:
    e=s.post(B+'/edits',json={}); show('EDIT',e)
    eid=e.json()['id']
    show('DETAILS',s.get(B+f'/edits/{eid}/details'))
    show('LISTINGS',s.get(B+f'/edits/{eid}/listings'))
    show('TRACKS',s.get(B+f'/edits/{eid}/tracks'))
    show('BUNDLES',s.get(B+f'/edits/{eid}/bundles'))
    s.delete(B+f'/edits/{eid}')
