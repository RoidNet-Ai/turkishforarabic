#!/usr/bin/env python3
"""Inspect or apply Play product prices (US anchor, official regional conversion).

Competitor-based pricing 2026-12-12 (docs/pricing-study-2026-12-12.md):
weekly 1.99, monthly 4.99, yearly 34.99, yearly-discount 22.99,
lifetime 69.99, lifetime-discount 44.99 USD. Regional prices come from
Play's pricing:convertRegionPrices so every region follows the US anchor.
Modes: inspect (read-only) | apply. Never submits anything for review.
Auth: play-sa.json service account written by the workflow from CI secrets.
"""
import copy
import sys

from google.oauth2 import service_account
from google.auth.transport.requests import AuthorizedSession

PKG = 'com.roidnet.turkishforarabic'
MODE = sys.argv[1] if len(sys.argv) > 1 else 'inspect'
TARGET_USD = {
    'pro_weekly': 1.99, 'pro_monthly': 4.99, 'pro_yearly': 34.99,
    'pro_yrdisc': 22.99, 'pro_lifetime': 69.99, 'pro_lifetime_discount': 44.99,
}
SUBS = ('pro_weekly', 'pro_monthly', 'pro_yearly', 'pro_yrdisc')
OTPS = ('pro_lifetime', 'pro_lifetime_discount')

creds = service_account.Credentials.from_service_account_file(
    'play-sa.json', scopes=['https://www.googleapis.com/auth/androidpublisher'])
s = AuthorizedSession(creds)
B = f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{PKG}'


def money(p):
    if not p:
        return None
    return int(p.get('units', '0')) + p.get('nanos', 0) / 1e9


def usd_money(v):
    units = int(v)
    return {'currencyCode': 'USD', 'units': str(units),
            'nanos': int(round((v - units) * 1e9))}


def converted(target):
    r = s.post(B + '/pricing:convertRegionPrices',
               json={'price': usd_money(target)})
    print('convertRegionPrices', target, '->', r.status_code)
    r.raise_for_status()
    d = r.json()
    regions = {k: v['price'] for k, v in d.get('convertedRegionPrices', {}).items()}
    other = d.get('convertedOtherRegionsPrice', {})
    return regions, other


def sub_us_price(sub):
    for bp in sub.get('basePlans', []):
        for rc in bp.get('regionalConfigs', []):
            if rc.get('regionCode') == 'US':
                return money(rc.get('price')), len(bp.get('regionalConfigs', []))
    return None, 0


def otp_us_price(otp):
    for po in otp.get('purchaseOptions', []):
        cfgs = po.get('regionalPricingAndAvailabilityConfigs', [])
        for rc in cfgs:
            if rc.get('regionCode') == 'US':
                return money(rc.get('price')), len(cfgs)
    return None, 0


def inspect():
    out = {}
    for suffix in SUBS:
        pid = f'{PKG}.{suffix}'
        r = s.get(f'{B}/subscriptions/{pid}')
        print('SUB', pid, r.status_code)
        if r.ok:
            price, n = sub_us_price(r.json())
            out[suffix] = price
            print(' ', suffix, 'US=', price, 'regions=', n, 'target=', TARGET_USD[suffix])
    for suffix in OTPS:
        pid = f'{PKG}.{suffix}'
        r = s.get(f'{B}/oneTimeProducts/{pid}')
        print('OTP', pid, r.status_code)
        if r.ok:
            price, n = otp_us_price(r.json())
            out[suffix] = price
            print(' ', suffix, 'US=', price, 'regions=', n, 'target=', TARGET_USD[suffix])
    return out


def apply_sub(suffix):
    pid = f'{PKG}.{suffix}'
    target = TARGET_USD[suffix]
    r = s.get(f'{B}/subscriptions/{pid}')
    r.raise_for_status()
    sub = r.json()
    before, _ = sub_us_price(sub)
    regions, other = converted(target)
    for bp in sub.get('basePlans', []):
        bp.pop('state', None)
        for rc in bp.get('regionalConfigs', []):
            conv = regions.get(rc.get('regionCode'))
            if conv:
                rc['price'] = conv
            rc['newSubscriberAvailability'] = True
        if other:
            bp['otherRegionsConfig'] = {
                'usdPrice': other.get('usdPrice'),
                'eurPrice': other.get('eurPrice'),
                'newSubscriberAvailability': True,
            }
    r = s.patch(f'{B}/subscriptions/{pid}',
                params={'updateMask': 'basePlans',
                        'regionsVersion.version': '2026/01'},
                json=sub)
    print('PATCH sub', suffix, before, '->', target, r.status_code, r.text[:400])
    return r.ok


def apply_otp(suffix):
    pid = f'{PKG}.{suffix}'
    target = TARGET_USD[suffix]
    r = s.get(f'{B}/oneTimeProducts/{pid}')
    r.raise_for_status()
    otp = r.json()
    before, _ = otp_us_price(otp)
    regions, other = converted(target)
    for po in otp.get('purchaseOptions', []):
        po.pop('state', None)
        for rc in po.get('regionalPricingAndAvailabilityConfigs', []):
            conv = regions.get(rc.get('regionCode'))
            if conv:
                rc['price'] = conv
            rc['availability'] = 'AVAILABLE'
        if other:
            po['newRegionsConfig'] = {
                'usdPrice': other.get('usdPrice'),
                'eurPrice': other.get('eurPrice'),
                'availability': 'AVAILABLE',
            }
    # monetization.onetimeproducts.patch; try param variants (404 seen with
    # regionsVersion on this endpoint while subscriptions accept it).
    for params in ({'updateMask': 'purchaseOptions'},
                   {'updateMask': 'purchaseOptions', 'regionsVersion.version': '2026/01'},
                   {'updateMask': 'purchaseOptions,taxAndComplianceSettings'}):
        r = s.patch(f'{B}/onetimeproducts/{pid}', params=params, json=otp)  # PATCH path is lowercase
        print('PATCH otp', suffix, before, '->', target, params, r.status_code,
              r.text[:300].replace('\n', ' '))
        if r.ok:
            return True
    return False


print('--- BEFORE ---')
inspect()
if MODE == 'apply':
    print('--- APPLY ---')
    ok = all([apply_sub(x) for x in SUBS] + [apply_otp(x) for x in OTPS])
    print('--- AFTER ---')
    after = inspect()
    match = all(after.get(k) is not None and abs(after[k] - v) < 0.005
                for k, v in TARGET_USD.items())
    print('RESULT', 'OK' if ok and match else 'CHECK', after)
    sys.exit(0 if ok and match else 1)
