# Changelog

Changelog for AMRAdapterOgury. 
OgurySdk [changelog](https://ogury-ltd.gitbook.io/release-notes/ios/ogury-sdk)

## [5.4.0] - 2026-12-01
### Updated
- Official release for OgurySdk 5.4.0

## [5.3.1] - 2026-10-27
### Updated
- Official release for OgurySdk 5.3.1
- Minimum iOS version raised to 15.0 (required by OgurySdk 5.3.1)
- COPPA flag is passed to Ogury via applyChildPrivacy
- Interstitial and rewarded show failures are now reported as show failures instead of being dropped

### Known issue
- Apps updating from OgurySdk 5.2.x can fail to show Ogury interstitial/rewarded ads (error 3001) until Ogury's cached configuration expires (about 12 hours). Fresh installs are not affected.

## [5.2.3] - 2026-08-10
### Updated
- Official release for OgurySdk 5.2.3
- SPM support added
- Minimum iOS version raised to 12.0 (required by OgurySdk 5.2.3)
- Migrated to the Ogury 5.x API: Ogury.startWith:completionHandler:, OguryBannerAdView, OguryRewardedAd and the renamed delegates

## [4.2.2.0] - 2023-11-23
### Updated
- Offical release for OgurySdk 4.2.2

## [4.2.0.1] - 2023-08-08
### Updated
- Offical release for OgurySdk 4.2.0

## [4.1.4.0] - 2023-07-11
### Updated
- Offical release for OgurySdk 4.1.4

## [4.1.2.0] - 2023-05-22
### Updated
- Offical release for OgurySdk 4.1.2

## [4.1.1.0] - 2023-03-14
### Updated
- Offical release for OgurySdk 4.1.1

## [4.1.0.0] - 2023-03-03
### Updated
- Offical release for OgurySdk 4.1.0

## [4.0.0.0] - 2023-01-09
### Updated
- Offical release for OgurySdk 4.0.0
