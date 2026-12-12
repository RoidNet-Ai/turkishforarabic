# iOS publish (App Store)

`.github/workflows/ios_publish.yml` + `tools/ios/asc_publish.py` (template from
dgsprep/nooraniqaida.learnquran): uploads fastlane/metadata/ios text,
store/ios/screenshots (generated in-workflow by tools/ios/make_screenshots.py
from store/frames/apple), and the IPA from ios-build.yml, then attaches the
build to the version. Idempotent; **never submits for review**.

Inputs: `dry_run` (read-only report), `skip_build` (metadata/screenshots
only), `run_id` (which iOS build artifact to take). Auto-runs after a
successful "iOS build" workflow.

Auth: repo secret `ASC_KEY_P8` (full .p8 PEM) + ASC_KEY_ID/ASC_ISSUER_ID in
the workflow env. `asc_iap_state.yml` inspects/aligns the six products
(pro_weekly, pro_monthly, pro_yearly, pro_yrdisc, pro_lifetime,
pro_lifetime_discount) with Play/RevenueCat; apply mode is idempotent and
never submits.
