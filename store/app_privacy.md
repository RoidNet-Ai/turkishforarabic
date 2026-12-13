# App Privacy (App Store Connect) + Data Safety answers

Source of truth in code: Google AdMob (free tier), RevenueCat (purchases),
shared_preferences (on-device progress). No account, no Firebase. AdMob may track via IDFA only after ATT consent (UMP consent flow).

## App Store Connect "App Privacy" (declare exactly this)
Data collected, none linked to identity:
- Device ID — Third-Party Advertising, Analytics (AdMob), used for tracking (ATT-gated)
- Coarse Location — Third-Party Advertising (AdMob)
- Product Interaction — Analytics, Third-Party Advertising (AdMob)
- Purchase History — App Functionality (RevenueCat)
- User ID — App Functionality (RevenueCat anonymous id)
Tracking: Yes — Device ID used for tracking across apps/websites for third-party advertising, only with ATT permission; NSPrivacyTracking=true with AdMob domains googleads.g.doubleclick.net and pagead2.googlesyndication.com in PrivacyInfo.xcprivacy, NSUserTrackingUsageDescription in Info.plist (localized ar/en/tr).
Matches ios/Runner/PrivacyInfo.xcprivacy. Entering these answers in ASC is a
dashboard step (no API); do it before submitting for review.

## Google Play Data Safety
Import store/data_safety.csv in Play Console (App content > Data safety >
Import). No workflow imports it; it is a manual console step before
production submission.

## Privacy policy / terms
- https://roidnet.com/links/app-privacy.html?utm_source=turkishforarabic
- https://roidnet.com/links/app-terms.html?utm_source=turkishforarabic
