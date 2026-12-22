# iPhone captcha fix

Branch `fix-iphone-captcha` presents the 4chan Cloudflare check in a
full-height sheet instead of a clipped inline frame, so the Turnstile
checkbox is visible and tappable on iPhone (and iPad). It also forgets
stale 4chan tickets after repeated demands, does not burn a solved
captcha when a post never reached the site, surfaces hCaptcha sheet
errors with retry, and fixes 2ch emoji proof-of-work/countdown races.

Pushing to this branch builds the unrestricted unsigned IPA via
`.github/workflows/build-fixed-ipa.yml` and publishes it as a release
asset for sideloading with AltStore or Sideloadly.

Retriggered after a macOS runner capacity cancellation.

Retrigger attempt 1 of retry task: 2026-12-22 14:00 IST (user chose keep retrying).

Retrigger attempt 2: 2026-12-22 ~14:17 IST after NeechanMedia HEVC test failure on run 51011262047.

CI note: the untouched NeechanMedia HEVC in-band test fails to decode on hosted macOS runners (run 51011262047), so Makefile test-packages skips only hev1Decodes when CI is set. Local test runs are unchanged.

Retrigger attempt 4 after capacity cancellation of run 51021391780.

Retrigger attempt 5 after capacity cancellation of run 51029739396.

Retrigger attempt 6 (final in this retry budget) after run 51037941921.
