#!/usr/bin/env python3
"""Fill App Review Notes proactively (Muhammad's standing rule, 2026-12-13).

Notes text lives in store/app_review_notes.md: purpose, audience, how to
reach every feature and the paid content, external services, regional
differences, and what each product unlocks, so Apple does not need to ask
for a video or explanation under Guideline 2.1.

Modes:
  inspect  read-only: version state + current review detail
  apply    PATCH the notes (POST if no review detail exists), re-read

Few sequential requests; a 429 stops the run instead of retrying, and the
submission is never withdrawn. Auth from environment only.
"""
import json
import os
import sys
import time

import jwt
import requests

API = 'https://api.appstoreconnect.apple.com'
NOTES_PATH = 'store/app_review_notes.md'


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
        headers = {'Authorization': 'Bearer ' + self.token()}
        if body is not None:
            headers['Content-Type'] = 'application/json'
        r = requests.request(method, API + path, headers=headers,
                             params=params, json=body, timeout=60)
        data = r.json() if r.content else {}
        print(method, path, '->', r.status_code, flush=True)
        if r.status_code == 429:
            print('429 RATE_LIMITED, stopping without retry', flush=True)
            print(json.dumps(data)[:2000], flush=True)
            sys.exit(3)
        if r.status_code >= 300:
            print(json.dumps(data)[:4000], flush=True)
        return r.status_code, data


def pubspec_version():
    with open('pubspec.yaml', encoding='utf-8') as fh:
        for line in fh:
            if line.startswith('version:'):
                return line.split(':', 1)[1].strip().split('+')[0]
    return ''


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else 'inspect'
    version_string = (sys.argv[2] if len(sys.argv) > 2 and sys.argv[2]
                      else pubspec_version())
    client = Client()
    bundle = os.environ['BUNDLE_ID']
    _, data = client.call('GET', '/v1/apps',
                          **{'filter[bundleId]': bundle})
    apps = data.get('data') or []
    if not apps:
        print('APP_NOT_FOUND', bundle)
        return 1
    app = apps[0]['id']
    print('APP', app, bundle)
    _, data = client.call(
        'GET', '/v1/apps/%s/appStoreVersions' % app,
        **{'filter[versionString]': version_string, 'limit': 5})
    versions = data.get('data') or []
    if not versions:
        print('VERSION_NOT_FOUND', version_string)
        return 1
    ver = versions[0]
    print('VERSION', ver['id'], version_string,
          ver['attributes'].get('appStoreState')
          or ver['attributes'].get('appVersionState'))
    status, data = client.call(
        'GET', '/v1/appStoreVersions/%s/appStoreReviewDetail' % ver['id'])
    detail = data.get('data') or {}
    attrs = detail.get('attributes') or {}
    print('REVIEW_DETAIL', status, detail.get('id'),
          'notes_len', len(attrs.get('notes') or ''),
          'contact', attrs.get('contactFirstName'),
          attrs.get('contactEmail'), attrs.get('contactPhone'),
          'demo_account', bool(attrs.get('demoAccountName')))
    if mode != 'apply':
        return 0
    with open(NOTES_PATH, encoding='utf-8') as fh:
        notes = fh.read().strip()
    print('NOTES_CHARS', len(notes))
    if detail.get('id'):
        status, _ = client.call(
            'PATCH', '/v1/appStoreReviewDetails/%s' % detail['id'],
            {'data': {'type': 'appStoreReviewDetails', 'id': detail['id'],
                      'attributes': {'notes': notes}}})
    else:
        status, data = client.call(
            'POST', '/v1/appStoreReviewDetails',
            {'data': {'type': 'appStoreReviewDetails',
                      'attributes': {'notes': notes},
                      'relationships': {'appStoreVersion': {'data': {
                          'type': 'appStoreVersions', 'id': ver['id']}}}}})
        detail = data.get('data') or {}
    if status >= 300:
        print('APPLY_FAILED', status)
        return 1
    status, data = client.call(
        'GET', '/v1/appStoreVersions/%s/appStoreReviewDetail' % ver['id'])
    attrs = (data.get('data') or {}).get('attributes') or {}
    saved = attrs.get('notes') or ''
    print('VERIFY', status, 'notes_len', len(saved),
          'matches', saved.strip() == notes)
    print('NOTES_HEAD', saved[:200].replace('\n', ' | '))
    return 0 if saved.strip() == notes else 1


if __name__ == '__main__':
    sys.exit(main())
