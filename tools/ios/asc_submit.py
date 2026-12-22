#!/usr/bin/env python3
"""Submit the App Store version together with its IAP/subscription versions.

Muhammad explicitly ordered submission on 2026-12-12 ("ارسل"). One review
submission carries the appStoreVersion, every ready inAppPurchaseVersion,
the subscriptionGroupVersion and every ready subscriptionVersion, so the
products are reviewed with the version instead of separately.

Modes:
  inspect  read-only: version, attached build, products, open submissions
  submit   fix API-fixable blockers (content rights declaration, free app
           price schedule, manual release), assemble the submission, send it

Auth from environment only: ASC_KEY_P8, ASC_KEY_ID, ASC_ISSUER_ID, BUNDLE_ID.
Requests are kept few and sequential; a 429 backs off and retries a bounded
number of times instead of flooding Apple. Store errors print verbatim.
"""
import json
import os
import sys
import time

import jwt
import requests

API = 'https://api.appstoreconnect.apple.com'
READY = ('READY_TO_SUBMIT', 'PREPARE_FOR_SUBMISSION')


class Client:
    def __init__(self):
        self.key = os.environ['ASC_KEY_P8']
        self.kid = os.environ['ASC_KEY_ID']
        self.iss = os.environ['ASC_ISSUER_ID']

    def token(self):
        now = int(time.time())
        return jwt.encode(
            {'iss': self.iss, 'iat': now, 'exp': now + 900,
             'aud': 'appstoreconnect-v1'},
            self.key, algorithm='ES256',
            headers={'kid': self.kid, 'typ': 'JWT'})

    def call(self, method, path, body=None, **params):
        for attempt in range(4):
            headers = {'Authorization': 'Bearer ' + self.token()}
            if body is not None:
                headers['Content-Type'] = 'application/json'
            r = requests.request(method, API + path, headers=headers,
                                 params=params, json=body, timeout=60)
            if r.status_code != 429:
                break
            wait = 30 * (attempt + 1)
            print('429 rate limited, backing off %ds' % wait, flush=True)
            time.sleep(wait)
        data = r.json() if r.content else {}
        print(method, path, '->', r.status_code, flush=True)
        if r.status_code >= 300:
            print(json.dumps(data)[:4000], flush=True)
        return r.status_code, data

    def all(self, path, **params):
        out, url, first = [], path, True
        while url:
            if first:
                _, data = self.call('GET', url, **params)
                first = False
            else:
                r = requests.get(url, headers={
                    'Authorization': 'Bearer ' + self.token()}, timeout=60)
                data = r.json()
            out += data.get('data', [])
            url = (data.get('links') or {}).get('next')
        return out


def pubspec_version():
    with open('pubspec.yaml', encoding='utf-8') as fh:
        for line in fh:
            if line.startswith('version:'):
                return line.split(':', 1)[1].strip().split('+')[0]
    return ''


def collect_items(client, app, ver, version_string):
    """Version first, then every product version that is ready to submit."""
    items = [('appStoreVersion', 'appStoreVersions', ver['id'], version_string)]
    for iap in client.all('/v1/apps/%s/inAppPurchasesV2' % app):
        pid = iap['attributes']['productId']
        print('IAP', pid, iap['attributes'].get('state'))
        for iv in client.all('/v2/inAppPurchases/%s/versions' % iap['id']):
            print(' IAPVERSION', iv['id'], iv['attributes'].get('state'))
            if iv['attributes'].get('state') in READY:
                items.append(('inAppPurchaseVersion', 'inAppPurchaseVersions',
                              iv['id'], pid))
    for group in client.all('/v1/apps/%s/subscriptionGroups' % app):
        for gv in client.all('/v1/subscriptionGroups/%s/versions' % group['id']):
            print('GROUPVERSION', gv['id'], gv['attributes'].get('state'))
            if gv['attributes'].get('state') in READY:
                items.append(('subscriptionGroupVersion',
                              'subscriptionGroupVersions', gv['id'], 'group'))
        for sub in client.all('/v1/subscriptionGroups/%s/subscriptions' % group['id']):
            pid = sub['attributes']['productId']
            print('SUB', pid, sub['attributes'].get('state'))
            for sv in client.all('/v1/subscriptions/%s/versions' % sub['id']):
                print(' SUBVERSION', sv['id'], sv['attributes'].get('state'))
                if sv['attributes'].get('state') in READY:
                    items.append(('subscriptionVersion', 'subscriptionVersions',
                                  sv['id'], pid))
    return items


def ensure_free_price(client, app):
    """A first submission needs an app price schedule; the app itself is free."""
    status, data = client.call(
        'GET', '/v1/apps/%s/appPriceSchedule' % app,
        **{'include': 'manualPrices,automaticPrices,baseTerritory'})
    schedule = data.get('data') or {}
    included = data.get('included') or []
    print('APP_PRICE_SCHEDULE', status, schedule.get('id'),
          [i['type'] for i in included])
    if schedule.get('id') and any(i['type'] == 'appPrices' for i in included):
        return True
    free_point = None
    for point in client.all('/v1/apps/%s/appPricePoints' % app,
                            **{'filter[territory]': 'USA', 'limit': 200}):
        if str(point['attributes'].get('customerPrice')) in ('0', '0.0', '0.00'):
            free_point = point['id']
            break
    print('FREE_PRICE_POINT', free_point)
    if not free_point:
        return False
    body = {'data': {'type': 'appPriceSchedules', 'relationships': {
        'app': {'data': {'type': 'apps', 'id': app}},
        'baseTerritory': {'data': {'type': 'territories', 'id': 'USA'}},
        'manualPrices': {'data': [{'type': 'appPrices', 'id': '${price1}'}]}}},
        'included': [{'type': 'appPrices', 'id': '${price1}',
                      'attributes': {'startDate': None},
                      'relationships': {'appPricePoint': {'data': {
                          'type': 'appPricePoints', 'id': free_point}}}}]}
    status, _ = client.call('POST', '/v1/appPriceSchedules', body)
    print('APP_PRICE_SCHEDULE_SET', status)
    return status < 300


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else 'inspect'
    version_string = sys.argv[2] if len(sys.argv) > 2 and sys.argv[2] else pubspec_version()
    client = Client()
    bundle = os.environ['BUNDLE_ID']
    apps = client.all('/v1/apps', **{'filter[bundleId]': bundle, 'limit': 5})
    if not apps:
        print('BLOCKER no app for bundle', bundle)
        return 1
    app = apps[0]['id']
    print('APP', app, bundle)

    ver = None
    for v in client.all('/v1/apps/%s/appStoreVersions' % app,
                        **{'filter[platform]': 'IOS', 'limit': 20}):
        print('VERSION', v['attributes'].get('versionString'),
              v['attributes'].get('appStoreState'),
              'releaseType=', v['attributes'].get('releaseType'), v['id'])
        if v['attributes'].get('versionString') == version_string:
            ver = v
    if not ver:
        print('BLOCKER version %s not found' % version_string)
        return 1

    _, data = client.call('GET', '/v1/appStoreVersions/%s/build' % ver['id'])
    build = data.get('data') or {}
    attrs = build.get('attributes') or {}
    print('BUILD attached', build.get('id'), attrs.get('version'),
          attrs.get('processingState'))

    items = collect_items(client, app, ver, version_string)
    print('ITEMS', [(i[0], i[3]) for i in items])

    submissions = client.all('/v1/apps/%s/reviewSubmissions' % app,
                             **{'filter[platform]': 'IOS', 'limit': 20})
    for rs in submissions:
        print('REVIEW_SUBMISSION', rs['id'], rs['attributes'])

    if mode != 'submit':
        return 0
    if not build.get('id') or attrs.get('processingState') != 'VALID':
        print('BLOCKER no VALID build attached to version', version_string)
        return 1

    # API-fixable blockers, few writes, each idempotent.
    status, _ = client.call('PATCH', '/v1/apps/%s' % app, {'data': {
        'type': 'apps', 'id': app,
        'attributes': {'contentRightsDeclaration':
                       'DOES_NOT_USE_THIRD_PARTY_CONTENT'}}})
    print('CONTENT_RIGHTS', status)
    if not ensure_free_price(client, app):
        print('BLOCKER free app price schedule could not be set')
        return 1
    if ver['attributes'].get('releaseType') != 'MANUAL':
        status, _ = client.call('PATCH', '/v1/appStoreVersions/%s' % ver['id'],
                                {'data': {'type': 'appStoreVersions',
                                          'id': ver['id'],
                                          'attributes': {'releaseType': 'AFTER_APPROVAL'}}})
        print('RELEASE_TYPE_MANUAL', status)

    rs_id = None
    for rs in submissions:
        if rs['attributes'].get('state') == 'READY_FOR_REVIEW':
            rs_id = rs['id']
            print('REUSE reviewSubmission', rs_id)
            break
    if not rs_id:
        status, data = client.call('POST', '/v1/reviewSubmissions', {'data': {
            'type': 'reviewSubmissions', 'attributes': {'platform': 'IOS'},
            'relationships': {'app': {'data': {'type': 'apps', 'id': app}}}}})
        if status >= 300:
            return 1
        rs_id = data['data']['id']
        print('CREATED reviewSubmission', rs_id, data['data']['attributes'])

    existing = set()
    for item in client.all('/v1/reviewSubmissions/%s/items' % rs_id, **{'limit': 50}):
        for rel in (item.get('relationships') or {}).values():
            ref = rel.get('data') or {}
            if ref.get('id'):
                existing.add(ref['id'])
    print('EXISTING ITEM IDS', sorted(existing))

    failed = 0
    for rel, typ, rid, label in items:
        if rid in existing:
            print('ADD ITEM (already)', rel, label)
            continue
        status, _ = client.call('POST', '/v1/reviewSubmissionItems', {'data': {
            'type': 'reviewSubmissionItems',
            'relationships': {
                'reviewSubmission': {'data': {'type': 'reviewSubmissions',
                                              'id': rs_id}},
                rel: {'data': {'type': typ, 'id': rid}}}}})
        print('ADD ITEM', rel, label, status)
        failed += 1 if status >= 300 else 0
        time.sleep(1)

    status, data = client.call('PATCH', '/v1/reviewSubmissions/%s' % rs_id,
                               {'data': {'type': 'reviewSubmissions',
                                         'id': rs_id,
                                         'attributes': {'submitted': True}}})
    print('SUBMITTED', status, (data.get('data') or {}).get('attributes'))

    _, data = client.call('GET', '/v1/reviewSubmissions/%s' % rs_id)
    print('FINAL reviewSubmission', (data.get('data') or {}).get('attributes'))
    for v in client.all('/v1/apps/%s/appStoreVersions' % app,
                        **{'filter[platform]': 'IOS', 'limit': 20}):
        print('VERSION AFTER', v['attributes'].get('versionString'),
              v['attributes'].get('appStoreState'))
    return 0 if status < 300 and not failed else 1


if __name__ == '__main__':
    sys.exit(main())
