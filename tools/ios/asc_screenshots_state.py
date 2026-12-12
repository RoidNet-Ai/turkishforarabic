#!/usr/bin/env python3
"""Read-only App Store screenshot inventory for the current editable version.

Few, deliberate ASC calls: versions (1), localizations (1), then one
screenshotSets call per locale with appScreenshots included. Stops on 429.
Never writes, never submits.
"""
import os, sys, time, json
import jwt, requests

API = 'https://api.appstoreconnect.apple.com'

def token():
    now = int(time.time())
    return jwt.encode({'iss': os.environ['ASC_ISSUER_ID'], 'iat': now,
                       'exp': now + 900, 'aud': 'appstoreconnect-v1'},
                      os.environ['ASC_KEY_P8'], algorithm='ES256',
                      headers={'kid': os.environ['ASC_KEY_ID'], 'typ': 'JWT'})

def get(path, **params):
    r = requests.get(API + path, params=params,
                     headers={'Authorization': 'Bearer ' + token()}, timeout=60)
    if r.status_code == 429:
        print('STOP 429 RATE_LIMIT_EXCEEDED on', path); sys.exit(2)
    if r.status_code >= 300:
        print('ERROR', r.status_code, path, r.text[:400]); sys.exit(1)
    return r.json()

def main():
    app = os.environ.get('ASC_APP_ID', '6844229229')
    versions = get(f'/v1/apps/{app}/appStoreVersions',
                   **{'filter[platform]': 'IOS', 'limit': 10})['data']
    for v in versions:
        a = v['attributes']
        print('VERSION', a.get('versionString'), a.get('appStoreState'), v['id'])
    editable = [v for v in versions if v['attributes'].get('appStoreState') in
                ('PREPARE_FOR_SUBMISSION', 'DEVELOPER_REJECTED', 'REJECTED',
                 'METADATA_REJECTED', 'INVALID_BINARY')]
    ver = (editable or versions)[0]
    print('CURRENT', ver['attributes'].get('versionString'),
          ver['attributes'].get('appStoreState'))
    locs = get(f"/v1/appStoreVersions/{ver['id']}/appStoreVersionLocalizations",
               limit=50)['data']
    summary = {}
    for loc in locs:
        locale = loc['attributes']['locale']
        body = get(f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets",
                   include='appScreenshots', limit=50)
        included = {i['id']: i for i in body.get('included', [])}
        summary[locale] = {}
        for s in body['data']:
            dtype = s['attributes']['screenshotDisplayType']
            refs = (s.get('relationships', {}).get('appScreenshots', {})
                    .get('data', []))
            shots = []
            for ref in refs:
                shot = included.get(ref['id'], {})
                at = shot.get('attributes', {})
                state = (at.get('assetDeliveryState') or {}).get('state')
                img = at.get('imageAsset') or {}
                shots.append({'file': at.get('fileName'), 'state': state,
                              'w': img.get('width'), 'h': img.get('height')})
            summary[locale][dtype] = shots
            states = {}
            for sh in shots:
                states[sh['state']] = states.get(sh['state'], 0) + 1
            print('SHOTS', locale, dtype, len(shots), json.dumps(states),
                  json.dumps(shots))
        if not body['data']:
            print('SHOTS', locale, 'NO_SETS')
        prev = get(f"/v1/appStoreVersionLocalizations/{loc['id']}/appPreviewSets",
                   include='appPreviews', limit=50)
        for ps in prev['data']:
            refs = (ps.get('relationships', {}).get('appPreviews', {})
                    .get('data', []))
            print('PREVIEWS', locale,
                  ps['attributes'].get('previewType'), len(refs))
        if not prev['data']:
            print('PREVIEWS', locale, 'NO_PREVIEW_SETS')
    print('SUMMARY_JSON', json.dumps(
        {loc: {dt: len(v) for dt, v in types.items()}
         for loc, types in summary.items()}))

if __name__ == '__main__':
    main()
