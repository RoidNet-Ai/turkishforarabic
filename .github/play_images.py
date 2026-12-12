import os,sys,glob
from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession
pkg=sys.argv[1]
c=service_account.Credentials.from_service_account_file('play-sa.json',scopes=['https://www.googleapis.com/auth/androidpublisher'])
s=AuthorizedSession(c)
B=f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'
U=f'https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications/{pkg}'
e=s.post(B+'/edits',json={}); e.raise_for_status(); eid=e.json()['id']
M='fastlane/metadata/android'
for d in sorted(os.listdir(M)):
    code='ar' if d=='ar-SA' else d
    shots=sorted(glob.glob(f'{M}/{d}/images/phoneScreenshots/*.png'))
    # Play caps phone screenshots at 8 per language (commit 403 above that);
    # keep the strongest eight in store order, repo keeps all ten frames.
    order=['01','02','07','08','09','10','03','06']
    by={os.path.basename(f)[:2]:f for f in shots}
    shots=[by[k] for k in order if k in by] or shots[:8]
    jobs=[('icon',[f'{M}/{d}/images/icon.png']),('featureGraphic',[f'{M}/{d}/images/featureGraphic.png']),('phoneScreenshots',shots)]
    for t,files in jobs:
        files=[f for f in files if os.path.exists(f)]
        if not files: print(f'IMAGES {code} {t}: none in repo'); continue
        r=s.delete(f'{B}/edits/{eid}/listings/{code}/{t}')
        if not r.ok: print(f'IMAGES {code} {t}: DELETE FAIL {r.status_code} {r.text[:200]!r}'); continue
        n=0
        for f in files:
            r=s.post(f'{U}/edits/{eid}/listings/{code}/{t}?uploadType=media',data=open(f,'rb').read(),headers={'Content-Type':'image/png'})
            if r.ok: n+=1
            else: print(f'IMAGES {code} {t}: REJECTED {os.path.basename(f)} {r.status_code} {r.text[:250]!r}')
        print(f'IMAGES {code} {t}: uploaded {n}/{len(files)}')
r=s.post(f'{B}/edits/{eid}:commit'); print('COMMIT',r.status_code,r.text[:300].replace('\n',' '))
if not r.ok: sys.exit(1)
