# App Privacy (App Store Connect) + Data Safety answers

Source of truth in code: Google AdMob (free tier), RevenueCat (purchases),
shared_preferences (on-device progress). No account, no Firebase, no ATT prompt.

## App Store Connect "App Privacy" (declare exactly this)
Data collected, none linked to identity, none used for tracking:
- Device ID — Third-Party Advertising, Analytics (AdMob)
- Coarse Location — Third-Party Advertising (AdMob)
- Product Interaction — Analytics, Third-Party Advertising (AdMob)
- Purchase History — App Functionality (RevenueCat)
- User ID — App Functionality (RevenueCat anonymous id)
Tracking: No (no ATT prompt, IDFA not accessed).
Matches ios/Runner/PrivacyInfo.xcprivacy. Entering these answers in ASC is a
dashboard step (no API); do it before submitting for review.

## Google Play Data Safety
Import store/data_safety.csv in Play Console (App content > Data safety >
Import). No workflow imports it; it is a manual console step before
production submission.

## Privacy policy / terms
- https://roidnet.com/links/app-privacy.html?utm_source=turkishforarabic
- https://roidnet.com/links/app-terms.html?utm_source=turkishforarabic
