#!/usr/bin/env python3
"""Offline tests for asc_iap_align pricing logic (no Apple contact).

Run: python3 -m unittest discover -s tools/ios -p 'test_*.py'
"""
import os
import sys
import unittest

os.environ.setdefault('BUNDLE_ID', 'com.example.test')
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# asc_iap_align imports jwt/requests at module level; they are installed in
# the asc_iap_state workflow but not necessarily on a bare CI runner.
try:
    import asc_iap_align as align
except ImportError:
    align = None


@unittest.skipIf(align is None, 'pyjwt/requests not installed')
class DifferingTerritoriesTest(unittest.TestCase):
    def test_stale_regional_prices_detected_despite_usa_and_count(self):
        # The production bug: USA already at the new price and all 175
        # territories priced, but most still on the old equalized points.
        targets = {f'T{i:03d}': (f'new-{i}', '10.00') for i in range(175)}
        targets['USA'] = ('new-usa', '34.99')
        current = dict(targets)
        for i in range(75):
            current[f'T{i:03d}'] = (f'old-{i}', '8.00')
        diff = align.differing_territories(current, targets)
        self.assertEqual(len(diff), 75)
        self.assertNotIn('USA', diff)

    def test_all_matching_is_idempotent(self):
        targets = {'USA': ('a', '34.99'), 'TUR': ('b', '999.99')}
        self.assertEqual(align.differing_territories(dict(targets), targets), [])

    def test_same_price_different_id_matches(self):
        targets = {'TUR': ('eq-id', '999.99')}
        current = {'TUR': ('other-id', '999.99')}
        self.assertEqual(align.differing_territories(current, targets), [])

    def test_missing_territory_differs(self):
        targets = {'USA': ('a', '34.99'), 'TUR': ('b', '999.99')}
        current = {'USA': ('a', '34.99')}
        self.assertEqual(align.differing_territories(current, targets), ['TUR'])

    def test_unknown_current_price_differs(self):
        targets = {'TUR': ('b', '999.99')}
        current = {'TUR': ('x', None)}
        self.assertEqual(align.differing_territories(current, targets), ['TUR'])


@unittest.skipIf(align is None, 'pyjwt/requests not installed')
class RateLimitTest(unittest.TestCase):
    def test_retry_after_parsing_and_cap(self):
        class Resp:
            headers = {'Retry-After': '9999'}
        self.assertEqual(align._retry_after_seconds(Resp(), 0), 120.0)

        class NoHeader:
            headers = {}
        self.assertEqual(align._retry_after_seconds(NoHeader(), 0), 10.0)
        self.assertEqual(align._retry_after_seconds(NoHeader(), 5), 120.0)



@unittest.skipIf(align is None, 'pyjwt/requests not installed')
class OneRequestPricingTest(unittest.TestCase):
    def test_subscription_reprice_is_one_patch_for_all_differing(self):
        # 148 stale territories must travel in ONE request body, not
        # 148 POSTs (that is what tripped Apple's 429).
        territories = [f'T{i:03d}' for i in range(148)]
        points = {t: {'id': f'point-{t}'} for t in territories}
        body = align.subscription_prices_patch('sub1', territories, points)
        self.assertEqual(body['data']['type'], 'subscriptions')
        self.assertEqual(body['data']['id'], 'sub1')
        refs = body['data']['relationships']['prices']['data']
        self.assertEqual(len(refs), 148)
        self.assertEqual(len(body['included']), 148)
        self.assertEqual([r['id'] for r in refs],
                         [i['id'] for i in body['included']])
        for inc, ter in zip(body['included'], territories):
            self.assertEqual(inc['type'], 'subscriptionPrices')
            self.assertIsNone(inc['attributes']['startDate'])
            rel = inc['relationships']
            self.assertEqual(rel['territory']['data']['id'], ter)
            self.assertEqual(
                rel['subscriptionPricePoint']['data']['id'], f'point-{ter}')

    def test_subscription_patch_empty_diff_sends_nothing(self):
        body = align.subscription_prices_patch('sub1', [], {})
        self.assertEqual(body['included'], [])
        self.assertEqual(body['data']['relationships']['prices']['data'], [])

    def test_iap_schedule_is_one_base_price_only(self):
        # One-time products: base territory + exactly one manual price;
        # Apple equalizes every other country itself.
        body = align.iap_price_schedule_body('iap1', 'point-usa')
        rel = body['data']['relationships']
        self.assertEqual(rel['baseTerritory']['data']['id'], 'USA')
        self.assertEqual(len(rel['manualPrices']['data']), 1)
        self.assertEqual(len(body['included']), 1)
        inc = body['included'][0]
        self.assertEqual(
            inc['relationships']['inAppPurchasePricePoint']['data']['id'],
            'point-usa')


if __name__ == '__main__':
    unittest.main()
