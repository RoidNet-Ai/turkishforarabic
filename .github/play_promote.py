"""Roll an existing draft release out on the Play internal track.

Reads the track, flips the release that carries the given version code from
draft to completed, and commits the edit. Internal only: the guard keeps this
script from ever touching alpha, beta or production.
"""
import json
import sys

from google.auth.transport.requests import AuthorizedSession
from google.oauth2 import service_account

pkg, track, code = sys.argv[1], sys.argv[2], str(sys.argv[3])
if track != 'internal':
    sys.exit(f'refusing track {track!r}: this script only rolls out internal')

creds = service_account.Credentials.from_service_account_file(
    'play-sa.json', scopes=['https://www.googleapis.com/auth/androidpublisher']
)
s = AuthorizedSession(creds)
base = f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{pkg}'

edit = s.post(base + '/edits', json={})
edit.raise_for_status()
eid = edit.json()['id']
print('EDIT', edit.status_code, eid)

tr = s.get(f'{base}/edits/{eid}/tracks/{track}')
tr.raise_for_status()
tracks = tr.json()
print('BEFORE', json.dumps(tracks.get('releases', [])))

hit = None
for rel in tracks.get('releases', []):
    if code in [str(v) for v in rel.get('versionCodes', [])]:
        hit = rel
        break
if hit is None:
    s.delete(f'{base}/edits/{eid}')
    sys.exit(f'version code {code} not found on {track}')

hit['status'] = 'completed'
# Play allows a single completed release per track, so the rollout replaces the
# previous one instead of stacking beside it. Older versions stay in the app's
# version history.
body = {'track': track, 'releases': [hit]}
upd = s.put(f'{base}/edits/{eid}/tracks/{track}', json=body)
print('PUT', upd.status_code, upd.text[:500])
if upd.status_code >= 300:
    s.delete(f'{base}/edits/{eid}')
    sys.exit(1)

com = s.post(f'{base}/edits/{eid}:commit')
print('COMMIT', com.status_code, com.text[:300])
if com.status_code >= 300:
    sys.exit(1)
print('ROLLED OUT', track, code)
