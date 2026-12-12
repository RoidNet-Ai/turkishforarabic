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


if __name__ == '__main__':
    unittest.main()
