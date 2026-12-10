import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:turkishforarabic/core/ad_unlocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('three videos a unit a day, and the last paid item stays locked',
      () async {
    expect(await AdUnlocks.grantsLeft('u'), 3);
    expect(await AdUnlocks.grant('u', 5), 1);
    expect(await AdUnlocks.grant('u', 5), 1);
    expect(await AdUnlocks.grant('u', 5), 1);
    expect(await AdUnlocks.grant('u', 5), 0, reason: 'fourth video is refused');
    expect(await AdUnlocks.of('u'), 3);
    expect(await AdUnlocks.grantsLeft('u'), 0);
  });

  test('an ad buys nothing when only the last paid item is left', () async {
    expect(AdUnlocks.roomFor(5, 4), 0);
    expect(AdUnlocks.roomFor(5, 2), 2);
    expect(AdUnlocks.roomFor(1, 0), 0);
    expect(await AdUnlocks.grant('tiny', 1), 0);
  });
}
