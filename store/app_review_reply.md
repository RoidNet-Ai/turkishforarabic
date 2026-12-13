# Reply for Resolution Center — Guideline 2.1 information request
# Paste the text between the markers into App Store Connect, and attach
# turkishforarabic-review-flow.mp4 (artifact of the review_video workflow).

---8<--- paste from here ---8<---
Hello App Review team,

Thank you for the request. The attached screen recording shows the complete typical user flow from launching the app: onboarding (skippable), the home screen, the graded courses with the free/paid split, a free lesson opening, a locked lesson and its Pro/rewarded-ad dialog, the paywall with all plans and prices, the one-time welcome offer, and the Dialogues, Phrases, Words (flashcards), Reading, Listening and Practice sections.

1. Screen recording: attached. The app has no account registration, no login and no account deletion, because there are no user accounts at all. There is no user-generated content, so no content reporting or blocking mechanism is needed. Accessing paid content is shown in the recording (locked lesson, dialog, paywall).

2. Purpose and target audience: Turkish for Arabic Speakers teaches Turkish to Arabic-speaking learners, from complete beginners to intermediate level. All Turkish content is explained in Arabic, which solves the main problem for this audience: most Turkish courses explain in English or Turkish only. It provides graded courses (A1, A2-B1, Everyday Turkish), dialogues, everyday phrases, vocabulary flashcards with spaced repetition, reading texts, listening drills, verb tables and quizzes, fully offline.

3. Setup and access: no login credentials or sample files are needed. Open the app, skip or finish the short onboarding, and every feature is immediately available from the home screen tabs (Learn, Practice, Progress, Info, Settings). In the Learn tab, section tiles open Sounds, Lessons, Reading, Listening, Dialogues, Phrases and Words. The alphabet, flashcards, reading and listening sections are completely free. In every other section the first 35% of items (capped at 100 per section) are free and open; locked items show a lock icon, and tapping one offers Pro or watching a rewarded ad (one ad unlocks one item, or 10 more practice questions; maximum 3 rewarded unlocks per section per day). The paywall is also reachable from Settings and from the Pro banner on the home screen. No purchase is required to review the app.

4. External services: subscriptions and purchases use RevenueCat (purchases_flutter) on top of StoreKit; no payment data reaches us. Advertising is Google AdMob (banner, interstitial, app-open, rewarded and native ads), removed for Pro users. Pronunciation uses the device's built-in text-to-speech, and daily reminders are local notifications. The app has no backend server, no analytics SDK, no authentication service and no AI service, and it collects no personal data itself. All learning content is bundled in the app and works offline; internet is only needed for ads and purchases.

5. Regional differences: none. The same app, content and free/paid split are offered in every territory; only prices are localized by Apple. There is no region-locked content.

6. Regulated industry / protected material: not applicable. This is an independent language-learning app; all lesson, dialogue and phrase text was written originally for this app. It contains no protected third-party material and is not affiliated with any government, school or exam body.

7. In-App Purchases: all six products unlock the same full "Pro" entitlement — every lesson, dialogue, phrase topic and verb table, unlimited practice, and ads removed. They differ only in billing period and price (US prices shown; localized per territory):
- pro_weekly: auto-renewable subscription, 1 week, $1.99.
- pro_monthly: auto-renewable subscription, 1 month, $4.99.
- pro_yearly: auto-renewable subscription, 1 year, $34.99.
- pro_yrdisc: auto-renewable subscription, 1 year at a discounted welcome price, $22.99.
- pro_lifetime: one-time purchase, lifetime Pro access, $69.99.
- pro_lifetime_discount: one-time purchase, lifetime Pro access at a discounted welcome price, $44.99.
The discounted products appear as a one-time welcome offer after the main paywall is closed; the regular products are always available on the main paywall. All six products are submitted together with this version.

The same information is also in the Notes field of the App Review Information section for future submissions. Please let us know if anything else is needed.

Best regards,
RoidNet — info@roidnet.com, +905510185488
---8<--- paste to here ---8<---
