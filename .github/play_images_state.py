"""Read-only: which images are live in the Play listing, per language."""
import hashlib
import json
import sys

from google.auth.transport.requests import AuthorizedSession
from google.oauth2 import service_account

pkg = sys.argv[1]
creds = service_account.Credentials.from_service_account_file(
    'play-sa.json', scopes=['https://www.googleapis.com/auth/androidpublisher']
)
s = AuthorizedSession(creds)
B = f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'

edit = s.post(B + '/edits', json={})
edit.raise_for_status()
eid = edit.json()['id']

kinds = ('phoneScreenshots', 'featureGraphic', 'icon', 'promoGraphic',
         'sevenInchScreenshots', 'tenInchScreenshots', 'tvBanner')
lst = s.get(f'{B}/edits/{eid}/listings')
print('LISTINGS', lst.status_code)
for l in lst.json().get('listings', []):
    lang = l['language']
    for t in kinds:
        r = s.get(f'{B}/edits/{eid}/listings/{lang}/{t}')
        if r.status_code != 200:
            continue
        imgs = r.json().get('images', [])
        if not imgs:
            continue
        print(f'LIVE {lang} {t} n={len(imgs)}')
        for i, im in enumerate(imgs):
            print(f'  {i} id={im.get("id")} url={im.get("url")}')
s.delete(f'{B}/edits/{eid}')

# Local files, hashed the same way the store hashes them, so a live id can be
# matched to a file in the repo.
import glob
import os
for f in sorted(glob.glob('fastlane/metadata/android/*/images/**/*.png',
                          recursive=True)):
    h = hashlib.sha1(open(f, 'rb').read()).hexdigest()
    print(f'LOCAL {h} {f}')
