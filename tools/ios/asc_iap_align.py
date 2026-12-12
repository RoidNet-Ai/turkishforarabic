#!/usr/bin/env python3
"""Inspect or align ASC IAP/subscription metadata with Play/RevenueCat.

Products (identical ids on Play, Apple and RevenueCat):
  subscriptions  pro_weekly, pro_monthly, pro_yearly, pro_yrdisc (discount)
  non-consumable pro_lifetime, pro_lifetime_discount (discount)
Modes: inspect (read-only) | apply (idempotent writes). Never submits for review.
Auth from env only: ASC_KEY_P8, ASC_KEY_ID, ASC_ISSUER_ID, BUNDLE_ID.
"""
import json, os, sys, time
# jwt/requests are imported lazily so the pure pricing logic below stays
# importable (and unit-testable) on a bare runner without those packages.

API = 'https://api.appstoreconnect.apple.com'
MODE = sys.argv[1] if len(sys.argv) > 1 else 'inspect'
BUNDLE = os.environ['BUNDLE_ID']
WEEKLY_ID = BUNDLE + '.pro_weekly'
MONTHLY_ID = BUNDLE + '.pro_monthly'
YEARLY_ID = BUNDLE + '.pro_yearly'
YRDISC_ID = BUNDLE + '.pro_yrdisc'
LIFETIME_ID = BUNDLE + '.pro_lifetime'
LIFEDISC_ID = BUNDLE + '.pro_lifetime_discount'
SUB_PERIOD = {WEEKLY_ID: 'ONE_WEEK', MONTHLY_ID: 'ONE_MONTH',
              YEARLY_ID: 'ONE_YEAR', YRDISC_ID: 'ONE_YEAR'}
# Play US prices actually charged (docs/price-table.md US rows); Apple price
# point nearest to these, equalized to all territories.
# Competitor-based pricing 2026-12-12 (docs/pricing-study-2026-12-12.md),
# identical US anchors on Play and Apple.
TARGET_USD = {WEEKLY_ID: 1.99, MONTHLY_ID: 4.99, YEARLY_ID: 34.99,
              YRDISC_ID: 22.99, LIFETIME_ID: 69.99, LIFEDISC_ID: 44.99}
NAMES = {
    WEEKLY_ID: 'Pro Weekly', MONTHLY_ID: 'Pro Monthly',
    YEARLY_ID: 'Pro Yearly', YRDISC_ID: 'Pro Yearly Discount',
    LIFETIME_ID: 'Pro Lifetime', LIFEDISC_ID: 'Pro Lifetime Discount',
}
# Display name (<=30) + description (<=45 subs, <=55 IAP) per locale, in
# ORDER: weekly, monthly, yearly, yearly-discount, lifetime, lifetime-discount.
LOC = {
    'en-US': ('Pro Weekly', 'Unlock all Turkish lessons for a week',
              'Pro Monthly', 'Unlock all Turkish lessons for a month',
              'Pro Yearly', 'Unlock all Turkish lessons for a year',
              'Pro Yearly (Welcome)', 'Welcome price: all lessons for a year',
              'Pro Lifetime', 'Unlock all Turkish lessons forever',
              'Pro Lifetime (Welcome)', 'Welcome price: all lessons forever'),
    'ar-SA': ('Pro أسبوعي', 'افتح كل دروس التركية لمدة أسبوع',
              'Pro شهري', 'افتح كل دروس التركية لمدة شهر',
              'Pro سنوي', 'افتح كل دروس التركية لمدة سنة',
              'Pro سنوي (ترحيبي)', 'سعر ترحيبي: كل الدروس لمدة سنة',
              'Pro مدى الحياة', 'افتح كل دروس التركية للأبد',
              'Pro مدى الحياة (ترحيبي)', 'سعر ترحيبي: كل الدروس للأبد'),
    'tr': ('Pro Haftalık', 'Tüm Türkçe dersleri bir hafta açın',
           'Pro Aylık', 'Tüm Türkçe dersleri bir ay açın',
           'Pro Yıllık', 'Tüm Türkçe dersleri bir yıl açın',
           'Pro Yıllık (Hoş Geldin)', 'Hoş geldin fiyatı: bir yıl tüm dersler',
           'Pro Ömür Boyu', 'Tüm Türkçe dersleri sonsuza dek açın',
           'Pro Ömür Boyu (Hoş Geldin)', 'Hoş geldin fiyatı: sonsuza dek tüm dersler'),
}
ORDER = [WEEKLY_ID, MONTHLY_ID, YEARLY_ID, YRDISC_ID, LIFETIME_ID, LIFEDISC_ID]
SUB_IDS = (WEEKLY_ID, MONTHLY_ID, YEARLY_ID, YRDISC_ID)

def token():
    import jwt
    now = int(time.time())
    return jwt.encode({'iss': os.environ['ASC_ISSUER_ID'], 'iat': now, 'exp': now + 900,
                       'aud': 'appstoreconnect-v1'}, os.environ['ASC_KEY_P8'],
                      algorithm='ES256', headers={'kid': os.environ['ASC_KEY_ID'], 'typ': 'JWT'})

class RateLimitedError(RuntimeError):
    """ASC kept answering 429; abort the run instead of insisting.

    The apply path is idempotent, so a later scheduled rerun resumes
    exactly where this one stopped.
    """


# Total 429 responses tolerated in one run before aborting. Each call also
# retries with backoff, so hitting this budget means Apple is firmly
# throttling us and further requests only extend the penalty.
MAX_429_TOTAL = 4
_429_seen = 0


def _retry_after_seconds(response, attempt):
    raw = response.headers.get('Retry-After')
    try:
        return min(float(raw), 120.0)
    except (TypeError, ValueError):
        return min(10.0 * (3 ** attempt), 120.0)


def call(method, path, body=None, **params):
    import requests
    global _429_seen
    for attempt in range(3):
        r = requests.request(method, API + path, headers={'Authorization': 'Bearer ' + token()},
                             params=params or None, json=body, timeout=60)
        print(method, path, '->', r.status_code)
        if r.status_code != 429:
            break
        _429_seen += 1
        if _429_seen > MAX_429_TOTAL or attempt == 2:
            raise RateLimitedError(
                f'ASC rate limit (429) on {method} {path}; '
                f'{_429_seen} rate-limited responses this run, aborting')
        wait = _retry_after_seconds(r, attempt)
        print(f'  429 rate limited, backing off {wait:.0f}s '
              f'(attempt {attempt + 1}/3, {_429_seen}/{MAX_429_TOTAL} this run)')
        time.sleep(wait)
    if r.status_code >= 300:
        print('  ERROR', r.text[:800])
        return r.status_code, {}
    return r.status_code, (r.json() if r.text else {})

def getall(path, **params):
    out, url, p = [], path, dict(params, limit=200)
    while url:
        s, d = call('GET', url, **p)
        if s >= 300:
            break
        out += d.get('data', [])
        nxt = (d.get('links') or {}).get('next')
        url = nxt.replace(API, '') if nxt else None
        p = {}
    return out

def nearest_price_point(points, target):
    best = None
    for pp in points:
        price = float(pp['attributes']['customerPrice'])
        if best is None or abs(price - target) < abs(best[1] - target):
            best = (pp, price)
    return best


def territory_of(price_point):
    """Territory id of a price point / equalization resource."""
    t = (price_point['attributes'].get('territory') or
         price_point.get('relationships', {}).get('territory', {}).get('data', {}).get('id'))
    if not t:
        import base64
        try:
            pad = '=' * (-len(price_point['id']) % 4)
            t = json.loads(base64.urlsafe_b64decode(price_point['id'] + pad)).get('t')
        except Exception:
            t = None
    return t


def differing_territories(current, targets):
    """Territories whose current price is not the target price point.

    current/targets map territory -> (price_point_id, customer_price).
    A territory matches when the price point id is identical, or when both
    customer prices are known and equal (ids can differ across resource
    shapes for the same point). Missing territories differ. Comparing per
    territory - not just the USA price and the territory count - is what
    catches stale regional prices left behind by a partial reprice: the
    count stays 175 and USA looks right while old prices linger elsewhere.
    """
    out = []
    for ter, (target_id, target_price) in targets.items():
        cur_id, cur_price = current.get(ter, (None, None))
        if cur_id is not None and cur_id == target_id:
            continue
        if (cur_price is not None and target_price is not None
                and abs(float(cur_price) - float(target_price)) <= 0.005):
            continue
        out.append(ter)
    return sorted(out)


def subscription_prices_patch(sub_id, territories, target_points):
    """One PATCH body repricing many territories at once.

    Muhammad's rule is one base (USA) price for every country. For
    one-time IAPs the API supports that literally (baseTerritory + one
    manual price; Apple equalizes the rest). For auto-renewable
    subscriptions it does not: Apple docs require an individual
    subscriptionPrices entry per territory, with no base-territory
    schedule. The safe equivalent is a single
    PATCH /v1/subscriptions/{id} (SubscriptionUpdateRequest) carrying
    every differing territory as an inline-created subscriptionPrices
    in `included` - one request per product instead of up to 175,
    which is what tripped Apple's 429 rate limit. Only differing
    territories are sent; matching ones are untouched (idempotent).
    """
    ids = [f'${{price-{i}}}' for i in range(len(territories))]
    return {
        'data': {'type': 'subscriptions', 'id': sub_id,
                 'relationships': {'prices': {'data': [
                     {'type': 'subscriptionPrices', 'id': i} for i in ids]}}},
        'included': [
            {'type': 'subscriptionPrices', 'id': ids[i],
             'attributes': {'startDate': None, 'preserveCurrentPrice': False},
             'relationships': {
                 'subscriptionPricePoint': {'data': {
                     'type': 'subscriptionPricePoints',
                     'id': target_points[ter]['id']}},
                 'territory': {'data': {'type': 'territories', 'id': ter}}}}
            for i, ter in enumerate(territories)],
    }


def iap_price_schedule_body(iap_id, base_point_id):
    """One base price for every country: baseTerritory USA + a single
    manual price; Apple equalizes all other territories automatically
    and keeps adjusting them. Never add per-territory manual prices."""
    return {
        'data': {'type': 'inAppPurchasePriceSchedules',
                 'relationships': {
                     'inAppPurchase': {'data': {'type': 'inAppPurchases',
                                                'id': iap_id}},
                     'baseTerritory': {'data': {'type': 'territories',
                                                'id': 'USA'}},
                     'manualPrices': {'data': [
                         {'type': 'inAppPurchasePrices', 'id': '${price1}'}]}}},
        'included': [{'type': 'inAppPurchasePrices', 'id': '${price1}',
                      'attributes': {'startDate': None},
                      'relationships': {'inAppPurchasePricePoint': {'data': {
                          'type': 'inAppPurchasePricePoints',
                          'id': base_point_id}}}}],
    }


def upload_review_screenshot(sub_id, pid):
    import hashlib, requests
    path = 'store/frames/apple/en/01.png'
    if not os.path.exists(path):
        print(' ', pid, 'review screenshot file missing', path); return
    data = open(path, 'rb').read()
    s, d = call('POST', '/v1/subscriptionAppStoreReviewScreenshots', {'data': {
        'type': 'subscriptionAppStoreReviewScreenshots',
        'attributes': {'fileName': '01.png', 'fileSize': len(data)},
        'relationships': {'subscription': {'data': {'type': 'subscriptions', 'id': sub_id}}}}})
    if s >= 300:
        print(' ', pid, 'review screenshot reserve failed', s); return
    shot = d['data']
    for op in shot['attributes'].get('uploadOperations', []):
        off, ln = op['offset'], op['length']
        headers = {h['name']: h['value'] for h in op.get('requestHeaders', [])}
        r = requests.request(op['method'], op['url'], headers=headers,
                             data=data[off:off + ln], timeout=120)
        print(' ', pid, 'screenshot chunk', off, ln, '->', r.status_code)
    s, d = call('PATCH', f"/v1/subscriptionAppStoreReviewScreenshots/{shot['id']}", {'data': {
        'type': 'subscriptionAppStoreReviewScreenshots', 'id': shot['id'],
        'attributes': {'uploaded': True,
                       'sourceFileChecksum': hashlib.md5(data).hexdigest()}}})
    print(' ', pid, 'review screenshot commit ->', s)


def upload_iap_review_screenshot(iap_id, pid):
    import hashlib, requests
    path = 'store/frames/apple/en/01.png'
    if not os.path.exists(path):
        print(' ', pid, 'iap review screenshot file missing'); return
    data = open(path, 'rb').read()
    s, d = call('POST', '/v1/inAppPurchaseAppStoreReviewScreenshots', {'data': {
        'type': 'inAppPurchaseAppStoreReviewScreenshots',
        'attributes': {'fileName': '01.png', 'fileSize': len(data)},
        'relationships': {'inAppPurchaseV2': {'data': {'type': 'inAppPurchases', 'id': iap_id}}}}})
    if s >= 300:
        print(' ', pid, 'iap review screenshot reserve failed', s); return
    shot = d['data']
    for op in shot['attributes'].get('uploadOperations', []):
        off, ln = op['offset'], op['length']
        headers = {h['name']: h['value'] for h in op.get('requestHeaders', [])}
        r = requests.request(op['method'], op['url'], headers=headers,
                             data=data[off:off + ln], timeout=120)
        print(' ', pid, 'iap screenshot chunk', off, ln, '->', r.status_code)
    s, d = call('PATCH', f"/v1/inAppPurchaseAppStoreReviewScreenshots/{shot['id']}", {'data': {
        'type': 'inAppPurchaseAppStoreReviewScreenshots', 'id': shot['id'],
        'attributes': {'uploaded': True, 'sourceFileChecksum': hashlib.md5(data).hexdigest()}}})
    print(' ', pid, 'iap review screenshot commit ->', s)

def main():
    apps = getall('/v1/apps', **{'filter[bundleId]': BUNDLE})
    if not apps:
        print('APP NOT FOUND'); return 1
    app = apps[0]
    print('APP', app['id'], app['attributes'].get('bundleId'), app['attributes'].get('name'),
          'primaryLocale=', app['attributes'].get('primaryLocale'))

    groups = getall(f"/v1/apps/{app['id']}/subscriptionGroups")
    subs = {}
    for g in groups:
        print('SUBGROUP', g['id'], g['attributes'].get('referenceName'))
        for loc in getall(f"/v1/subscriptionGroups/{g['id']}/subscriptionGroupLocalizations"):
            a = loc['attributes']; print('  GROUPLOC', a.get('locale'), a.get('name'))
        for sub in getall(f"/v1/subscriptionGroups/{g['id']}/subscriptions"):
            a = sub['attributes']; subs[a['productId']] = (g, sub)
            print('SUB', a['productId'], a.get('state'), a.get('subscriptionPeriod'),
                  a.get('name'), 'level=', a.get('groupLevel'))
    iaps = {}
    for iap in getall(f"/v1/apps/{app['id']}/inAppPurchasesV2"):
        a = iap['attributes']; iaps[a['productId']] = iap
        print('IAP', a['productId'], a.get('state'), a.get('inAppPurchaseType'), a.get('name'))

    def inspect_sub(pid):
        if pid not in subs:
            print(pid, 'MISSING'); return
        _, sub = subs[pid]
        for loc in getall(f"/v1/subscriptions/{sub['id']}/subscriptionLocalizations"):
            a = loc['attributes']; print(' ', pid, 'LOC', a.get('locale'), a.get('name'), '|', a.get('description'))
        s, d = call('GET', f"/v1/subscriptions/{sub['id']}/prices", include='subscriptionPricePoint,territory', limit=200)
        inc = {i['id']: i for i in d.get('included', [])}
        usa_price = None
        for pr in d.get('data', []):
            rel = pr.get('relationships', {})
            pp = inc.get(rel.get('subscriptionPricePoint', {}).get('data', {}).get('id'), {})
            ter = rel.get('territory', {}).get('data', {}).get('id')
            if ter == 'USA':
                usa_price = pp.get('attributes', {}).get('customerPrice')
        print(' ', pid, 'PRICES territories=', len(d.get('data', [])), 'USA=', usa_price)
        s, d = call('GET', f"/v1/subscriptions/{sub['id']}/subscriptionAvailability",
                    include='availableTerritories', **{'limit[availableTerritories]': 50})
        if s < 300 and d.get('data'):
            print(' ', pid, 'AVAIL newTerritories=', d['data']['attributes'].get('availableInNewTerritories'),
                  'territories=', len(d.get('included', [])))
        else:
            print(' ', pid, 'AVAIL none')
        s, d = call('GET', f"/v1/subscriptions/{sub['id']}/appStoreReviewScreenshot")
        print(' ', pid, 'REVIEWSCREENSHOT', s, (d.get('data') or {}).get('id'),
              (d.get('data') or {}).get('attributes'))
        s2, d2 = call('GET', f"/v1/subscriptions/{sub['id']}")
        print(' ', pid, 'ATTRS', d2.get('data', {}).get('attributes'))
        s3, d3 = call('GET', f"/v1/subscriptions/{sub['id']}/subscriptionAvailability")
        if d3.get('data'):
            av = getall(f"/v1/subscriptionAvailabilities/{d3['data']['id']}/availableTerritories")
            print(' ', pid, 'AVAILTERR count=', len(av))
        pts = getall(f"/v1/subscriptions/{sub['id']}/pricePoints", **{'filter[territory]': 'USA'})
        best = nearest_price_point(pts, TARGET_USD[pid])
        print(' ', pid, 'USA pricePoints=', len(pts), 'nearest to', TARGET_USD[pid], '=',
              best[1] if best else None)

    def inspect_iap(pid):
        if pid not in iaps:
            print(pid, 'MISSING'); return
        iap = iaps[pid]
        for loc in getall(f"/v2/inAppPurchases/{iap['id']}/inAppPurchaseLocalizations"):
            a = loc['attributes']; print(' ', pid, 'LOC', a.get('locale'), a.get('name'), '|', a.get('description'))
        s, d = call('GET', f"/v2/inAppPurchases/{iap['id']}/iapPriceSchedule")
        usa_price = None
        if s < 300 and d.get('data'):
            sched_id = d['data']['id']
            s2, d2 = call('GET', f"/v1/inAppPurchasePriceSchedules/{sched_id}/manualPrices",
                          include='inAppPurchasePricePoint,territory', limit=200)
            inc = {i['id']: i for i in d2.get('included', [])}
            for mp in d2.get('data', []):
                rel = mp.get('relationships', {})
                ter = rel.get('territory', {}).get('data', {}).get('id')
                pp = inc.get(rel.get('inAppPurchasePricePoint', {}).get('data', {}).get('id'), {})
                if ter in (None, 'USA'):
                    usa_price = pp.get('attributes', {}).get('customerPrice')
        print(' ', pid, 'PRICESCHEDULE', s, 'USA=', usa_price)
        s, d = call('GET', f"/v2/inAppPurchases/{iap['id']}/inAppPurchaseAvailability",
                    include='availableTerritories', **{'limit[availableTerritories]': 50})
        if s < 300 and d.get('data'):
            print(' ', pid, 'AVAIL newTerritories=', d['data']['attributes'].get('availableInNewTerritories'),
                  'territories=', len(d.get('included', [])))
        else:
            print(' ', pid, 'AVAIL none')
        pts = getall(f"/v2/inAppPurchases/{iap['id']}/pricePoints", **{'filter[territory]': 'USA'})
        best = nearest_price_point(pts, TARGET_USD[pid])
        print(' ', pid, 'USA pricePoints=', len(pts), 'nearest to', TARGET_USD[pid], '=',
              best[1] if best else None)

    print('--- BEFORE ---')
    for pid in ORDER:
        (inspect_sub if pid in SUB_IDS else inspect_iap)(pid)
    if MODE != 'apply':
        return 0

    print('--- APPLY ---')
    territories = [t['id'] for t in getall('/v1/territories')]
    print('territories total', len(territories))
    group = groups[0] if groups else None
    if group is None:
        print('BLOCKER no subscription group'); return 1

    # Create any missing subscription / IAP so Apple matches Play/RevenueCat.
    for pid in SUB_IDS:
        if pid not in subs:
            s, d = call('POST', '/v1/subscriptions', {'data': {
                'type': 'subscriptions',
                'attributes': {'name': NAMES[pid], 'productId': pid,
                               'subscriptionPeriod': SUB_PERIOD[pid],
                               'familySharable': False},
                'relationships': {'group': {'data': {'type': 'subscriptionGroups', 'id': group['id']}}}}})
            if s < 300:
                subs[pid] = (group, d['data']); print('created sub', pid, d['data']['id'])
    for pid in (LIFETIME_ID, LIFEDISC_ID):
        if pid not in iaps:
            s, d = call('POST', '/v2/inAppPurchases', {'data': {
                'type': 'inAppPurchases',
                'attributes': {'name': NAMES[pid], 'productId': pid,
                               'inAppPurchaseType': 'NON_CONSUMABLE', 'familySharable': False},
                'relationships': {'app': {'data': {'type': 'apps', 'id': app['id']}}}}})
            if s < 300:
                iaps[pid] = d['data']; print('created iap', pid, d['data']['id'])

    def ensure_sub(pid, idx):
        if pid not in subs:
            print(pid, 'still missing, skip'); return
        _, sub = subs[pid]
        have = {l['attributes']['locale'] for l in
                getall(f"/v1/subscriptions/{sub['id']}/subscriptionLocalizations")}
        for locale, vals in LOC.items():
            if locale in have:
                continue
            name, desc = vals[idx], vals[idx + 1][:45]
            s, d = call('POST', '/v1/subscriptionLocalizations', {'data': {
                'type': 'subscriptionLocalizations',
                'attributes': {'name': name[:30], 'description': desc, 'locale': locale},
                'relationships': {'subscription': {'data': {'type': 'subscriptions', 'id': sub['id']}}}}})
            print(' ', pid, 'addloc', locale, s)
        # Availability: all territories.
        s, d = call('GET', f"/v1/subscriptions/{sub['id']}/subscriptionAvailability")
        if s < 300 and d.get('data'):
            av = getall(f"/v1/subscriptionAvailabilities/{d['data']['id']}/availableTerritories")
            if len(av) < len(territories):
                s2, _ = call('PATCH', f"/v1/subscriptionAvailabilities/{d['data']['id']}", {'data': {
                    'type': 'subscriptionAvailabilities', 'id': d['data']['id'],
                    'attributes': {'availableInNewTerritories': True},
                    'relationships': {'availableTerritories':
                        {'data': [{'type': 'territories', 'id': t} for t in territories]}}}})
                print(' ', pid, 'patch availability', len(av), '->', len(territories), s2)
        if s >= 300 or not d.get('data'):
            s, d = call('POST', '/v1/subscriptionAvailabilities', {'data': {
                'type': 'subscriptionAvailabilities',
                'attributes': {'availableInNewTerritories': True},
                'relationships': {
                    'subscription': {'data': {'type': 'subscriptions', 'id': sub['id']}},
                    'availableTerritories': {'data': [{'type': 'territories', 'id': t} for t in territories]}}}})
            print(' ', pid, 'set availability', len(territories), '->', s)

        # Price: compare EVERY territory's current price point with the
        # equalized target point and reprice only the differing ones.
        # Checking only the USA price / territory count misses stale
        # regional prices after a partial (e.g. rate-limited) reprice:
        # USA is already right and the count is still 175, yet dozens of
        # territories keep the old price. When everything already
        # matches this posts nothing (idempotent).
        s, d = call('GET', f"/v1/subscriptions/{sub['id']}/prices",
                    include='subscriptionPricePoint,territory', limit=200)
        inc0 = {i['id']: i for i in d.get('included', [])}
        current = {}
        for pr in d.get('data', []):
            rel = pr.get('relationships', {})
            ter = rel.get('territory', {}).get('data', {}).get('id')
            pp_id = rel.get('subscriptionPricePoint', {}).get('data', {}).get('id')
            pp0 = inc0.get(pp_id, {})
            if ter:
                current[ter] = (pp_id, pp0.get('attributes', {}).get('customerPrice'))
        usa_now = current.get('USA', (None, None))[1]
        print(' ', pid, 'USA price now=', usa_now, 'target=', TARGET_USD[pid],
              'priced territories=', len(current))
        pts = getall(f"/v1/subscriptions/{sub['id']}/pricePoints", **{'filter[territory]': 'USA'})
        best = nearest_price_point(pts, TARGET_USD[pid])
        if best:
            pp, price = best
            eq = getall(f"/v1/subscriptionPricePoints/{pp['id']}/equalizations")
            targets = {'USA': (pp['id'], pp['attributes'].get('customerPrice'))}
            target_points = {'USA': pp}
            for e in eq:
                ter = territory_of(e)
                if ter and ter not in targets:
                    targets[ter] = (e['id'], e['attributes'].get('customerPrice'))
                    target_points[ter] = e
            diff = differing_territories(current, targets)
            print(' ', pid, 'USA target point', price, 'target territories=', len(targets),
                  'already matching=', len(targets) - len(diff), 'to reprice=', len(diff))
            if diff:
                # One request for every differing territory (see
                # subscription_prices_patch): per-territory POSTs are
                # what hit Apple's 429 and left stale prices behind.
                s2, d2 = call('PATCH', f"/v1/subscriptions/{sub['id']}",
                              subscription_prices_patch(sub['id'], diff,
                                                        target_points))
                print(' ', pid, 'one-request reprice of', len(diff),
                      'territories ->', s2)
                if s2 >= 300:
                    print(' ', pid, 'reprice failed, NOT falling back to',
                          'per-territory POSTs:', json.dumps(d2)[:400])
        # App Review screenshot (required to leave MISSING_METADATA).
        s, d = call('GET', f"/v1/subscriptions/{sub['id']}/appStoreReviewScreenshot")
        if s >= 300 or not d.get('data'):
            upload_review_screenshot(sub['id'], pid)
    def ensure_iap(pid, idx):
        if pid not in iaps:
            print(pid, 'still missing, skip'); return
        iap = iaps[pid]
        have = {l['attributes']['locale'] for l in
                getall(f"/v2/inAppPurchases/{iap['id']}/inAppPurchaseLocalizations")}
        for locale, vals in LOC.items():
            if locale in have:
                continue
            name, desc = vals[idx], vals[idx + 1][:55]
            s, d = call('POST', '/v1/inAppPurchaseLocalizations', {'data': {
                'type': 'inAppPurchaseLocalizations',
                'attributes': {'name': name[:30], 'description': desc, 'locale': locale},
                'relationships': {'inAppPurchaseV2': {'data': {'type': 'inAppPurchases', 'id': iap['id']}}}}})
            print(' ', pid, 'addloc', locale, s)
        s, d = call('GET', f"/v2/inAppPurchases/{iap['id']}/iapPriceSchedule")
        usa_now = None
        manual_ter = set()
        if s < 300 and d.get('data'):
            s2, d2 = call('GET', f"/v1/inAppPurchasePriceSchedules/{d['data']['id']}/manualPrices",
                          include='inAppPurchasePricePoint,territory', limit=200)
            inc = {i['id']: i for i in d2.get('included', [])}
            for mp in d2.get('data', []):
                rel = mp.get('relationships', {})
                ter = rel.get('territory', {}).get('data', {}).get('id')
                pp = inc.get(rel.get('inAppPurchasePricePoint', {}).get('data', {}).get('id'), {})
                if ter:
                    manual_ter.add(ter)
                if ter in (None, 'USA'):
                    usa_now = pp.get('attributes', {}).get('customerPrice')
        print(' ', pid, 'USA price now=', usa_now, 'target=', TARGET_USD[pid],
              'manual territories=', sorted(manual_ter))
        # A schedule whose base (USA) price matches can still carry stale
        # manual prices for other territories; reposting the schedule with
        # only the base manual price lets Apple equalize the rest again.
        if (s >= 300 or not d.get('data') or usa_now is None
                or abs(float(usa_now) - TARGET_USD[pid]) > 0.005
                or manual_ter - {'USA'}):
            pts = getall(f"/v2/inAppPurchases/{iap['id']}/pricePoints", **{'filter[territory]': 'USA'})
            best = nearest_price_point(pts, TARGET_USD[pid])
            if best:
                pp, price = best
                s, d = call('POST', '/v1/inAppPurchasePriceSchedules',
                            iap_price_schedule_body(iap['id'], pp['id']))
                print(' ', pid, 'set USA price', price, '->', s)
        s, d = call('GET', f"/v2/inAppPurchases/{iap['id']}/inAppPurchaseAvailability")
        if s >= 300 or not d.get('data'):
            s, d = call('POST', '/v1/inAppPurchaseAvailabilities', {'data': {
                'type': 'inAppPurchaseAvailabilities',
                'attributes': {'availableInNewTerritories': True},
                'relationships': {
                    'inAppPurchase': {'data': {'type': 'inAppPurchases', 'id': iap['id']}},
                    'availableTerritories': {'data': [{'type': 'territories', 'id': t} for t in territories]}}}})
            print(' ', pid, 'set availability', len(territories), '->', s)
        s, d = call('GET', f"/v2/inAppPurchases/{iap['id']}/appStoreReviewScreenshot")
        print(' ', pid, 'REVIEWSCREENSHOT', s, (d.get('data') or {}).get('id'))
        if s >= 300 or not d.get('data'):
            upload_iap_review_screenshot(iap['id'], pid)

    # Group localizations for all locales (name Pro).
    have_gloc = {l['attributes']['locale'] for l in
                 getall(f"/v1/subscriptionGroups/{group['id']}/subscriptionGroupLocalizations")}
    for locale in LOC:
        if locale in have_gloc:
            continue
        s, d = call('POST', '/v1/subscriptionGroupLocalizations', {'data': {
            'type': 'subscriptionGroupLocalizations',
            'attributes': {'name': 'Pro', 'locale': locale},
            'relationships': {'subscriptionGroup': {'data': {'type': 'subscriptionGroups', 'id': group['id']}}}}})
        print(' grouploc', locale, s)
    for i, pid in enumerate(SUB_IDS):
        ensure_sub(pid, i * 2)
    ensure_iap(LIFETIME_ID, 8)
    ensure_iap(LIFEDISC_ID, 10)

    print('--- AFTER ---')
    subs.clear(); iaps.clear()
    for g in getall(f"/v1/apps/{app['id']}/subscriptionGroups"):
        for sub in getall(f"/v1/subscriptionGroups/{g['id']}/subscriptions"):
            subs[sub['attributes']['productId']] = (g, sub)
            print('SUB', sub['attributes']['productId'], sub['attributes'].get('state'))
    for iap in getall(f"/v1/apps/{app['id']}/inAppPurchasesV2"):
        iaps[iap['attributes']['productId']] = iap
        print('IAP', iap['attributes']['productId'], iap['attributes'].get('state'))
    for pid in ORDER:
        (inspect_sub if pid in SUB_IDS else inspect_iap)(pid)
    return 0

if __name__ == '__main__':
    try:
        sys.exit(main())
    except RateLimitedError as e:
        print('ABORTED', e)
        print('Apply is idempotent; rerun later to resume where this stopped.')
        sys.exit(2)

