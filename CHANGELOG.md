## Unreleased

* **Reproductive health types**: `HealthDataType` now includes the 15 types iOS SDK 0.17.0 already supports: `intermenstrualBleeding`, `infrequentMenstrualCycles`, `irregularMenstrualCycles`, `persistentIntermenstrualBleeding` and `prolongedMenstrualPeriods` (iOS 16+), `progesteroneTestResult`, `contraceptive`, `pregnancy`, `pregnancyTestResult`, `lactation`, `bleedingDuringPregnancy` and `bleedingAfterPregnancy` (iOS 18+), `menopausalState` and `bleedingAfterMenopause` (iOS 27+), `basalBodyTemperature`. On Android, `intermenstrualBleeding` and `basalBodyTemperature` are also read from Health Connect.
* **Symptoms and health events** (the-momentum/open-wearables#453): `HealthDataType` now includes 39 HealthKit symptoms (`headache`, `fatigue`, `nausea`…) and 12 health events (`highHeartRateEvent`, `irregularHeartRhythmEvent`, `appleStandHour`…; `sleepApneaEvent` needs iOS 18+, `hypertensionEvent` iOS 26.2+). **Requires a native iOS SDK release after 0.17.0**: until this plugin depends on one, they are ignored.
* The other new types are iOS-only and are ignored on Android.
* Apps that pass `HealthDataType.values` to `requestAuthorization` now ask for the new types too, so users can see the permission screen again.

## 0.0.29

* Bumped native iOS SDK dependency from `~> 0.16.0` to `~> 0.17.0` (CocoaPods and SPM).
  - **Deleted samples reach the server**: a sample deleted in HealthKit (heart rate, steps, energy and the other series types, food and water excluded, last year) is removed on the server too. The SDK resends the whole day with `data.replaceRanges`. Requires an Open Wearables release with range replacement (the-momentum/open-wearables#2205); older backends keep the deleted samples.
  - **Percentages on a 0-100 scale**: body fat, walking asymmetry and the other `%` values are sent as 0-100, the same as on Android. **Requires Open Wearables 0.11.0 or later**: older backends multiply them by 100 again. Upgrade the backend before releasing an app with this version.
  - Third-party writes (e.g. Oura) no longer report the relaying iPhone as their device.
* Bumped native Android SDK from `v0.13.3` to `v0.14.0`.
  - **Deleted records reach the server**: records deleted in Health Connect (series types, last year) are removed on the server the same way as on iOS. On Samsung Health this covers heart rate, blood oxygen, blood glucose, blood pressure, body temperature, floors climbed and body composition, not steps or active calories. Same backend requirement.
  - **Background sync works on phones without Samsung Health**: Pixel, OnePlus, Xiaomi and other phones now read Health Connect in background sync instead of stopping.
  - **No foreground service**: background sync no longer shows a notification, and `setSyncNotification` does nothing. Apps that post their own notifications must declare `POST_NOTIFICATIONS` in their own manifest.
* The new native types of these releases (iOS women's health types, sleeping wrist temperature, workout routes; Health Connect women's health) are not in `HealthDataType` yet.

## 0.0.28

* Bumped native Android SDK from `v0.13.2` to `v0.13.3`.
  - **Release builds with AGP 9 no longer crash on start**: apps built with Android Gradle Plugin 9.0 and `isMinifyEnabled = true` crashed before the first frame in `androidx.startup.InitializationProvider` (`Failed to create an instance of class androidx.work.impl.WorkDatabase`). R8 9.0 removed the constructor Room uses to create WorkManager's database. The SDK now uses WorkManager 2.12.0 and ships keep rules for it. Apps on AGP 8 were not affected. Apps that added their own Room keep rules for this can drop them.

## 0.0.27

* Bumped native Android SDK from `v0.13.1` to `v0.13.2`.
  - **Health Connect authorization no longer fails after the data grant**: when the user granted data types, `requestAuthorization` now returns `true` even if the follow-up background/history permission request fails. Before, on Android 14+ devices without the Health Connect app package, the fallback screen could not be opened and the whole call returned `false`. Background and history read are now requested only when Health Connect reports them available.

## 0.0.26

* Bumped native iOS SDK dependency from `~> 0.15.0` to `~> 0.16.0` (CocoaPods and SPM).
  - **Heart rate recovery**: `HealthDataType.heartRateRecoveryOneMinute` (iOS 16+), the one-minute post-workout HR drop Apple Watch writes after a recorded workout.
  - **HRV RMSSD**: `HealthDataType.heartRateVariabilityRMSSD` (iOS 27+, built with Xcode 27). Skipped on older iOS versions and older Xcode builds.
  - **All HealthKit dietary types** (#58): `HealthDataType` now includes all 39 dietary quantity types (fiber, sugar, fats, cholesterol, sodium, vitamins, minerals, caffeine…). Requesting any dietary type also reads HealthKit food entries, so nutrients are grouped by meal. Requires Open Wearables 0.10.0 or later.
  - New types are iOS-only and are ignored on Android.
* iOS Swift Package Manager support (#52). CocoaPods still works.

## 0.0.25

* Bumped native Android SDK dependency from `v0.13.0` to `v0.13.1` (JitPack `com.github.the-momentum.open_wearables_android_sdk:sdk:v0.13.1`).
  - A partial Health Connect or Samsung Health grant is enough. Sync uploads the granted types, and Start Sync appears after that screen.
  - Samsung `activeEnergy` is active calories, not distance reported as kcal.
  - Samsung steps and active calories re-read the last 48 hours, aligned to the hour, so a late watch batch can replace that hour.

## 0.0.24

* Bumped native Android SDK dependency from `v0.12.0` to `v0.13.0` (JitPack `com.github.the-momentum.open_wearables_android_sdk:sdk:v0.13.0`).
  - Incremental sync uses Health Connect change tokens and Samsung `readChanges`, so backfilled records are no longer dropped.
  - Background sync starts immediately and retries when the device is locked. An open app reads 2000 records per page; background stays at 100.
  - `signOut()` tells the backend the connection was removed. Every `signIn()`, and switching between Samsung Health and Health Connect, starts a full export.
  - Samsung workout codes are sent as activity names, and integer body-composition values are no longer dropped.
  - Implausible timestamps are rejected, and Health Connect history permission is requested so full export is not limited to the recent window.

## 0.0.23

* Bumped native iOS SDK dependency from `~> 0.14.0` to `~> 0.15.0`.
* **iOS workout effort** (#51): `HealthDataType` now includes `workoutEffortScore` and `estimatedWorkoutEffortScore` (iOS 18+), plus the iOS aliases `restingEnergy` and `bloodOxygen`.
* **iOS tokenRefreshURL**: `configure(host:, tokenRefreshURL:)` forwards an optional absolute refresh endpoint to the native iOS SDK when the auth/mint server is not the sync host. Ignored on Android.
* **iOS cycling metrics** (#44 / #63): `HealthDataType` now includes `cyclingPower`, `cyclingCadence`, `cyclingSpeed`, and `cyclingFunctionalThresholdPower` so `HealthDataType.values` requests them during HealthKit authorization.
* **iOS running dynamics** (#13 / #55): `HealthDataType` now includes `runningPower`, `runningVerticalOscillation`, and `runningGroundContactTime` so `HealthDataType.values` requests them during HealthKit authorization.

## 0.0.22

* Bumped native Android SDK dependency from `v0.11.2` to `v0.12.0`.
  - Health Connect now reads power, speed, cycling cadence, and total calories (previously dropped silently).
  - Workout sessions include HR / power / speed / distance / calorie / cadence aggregates.
  - Descending pagination no longer re-includes range records; record-count page size capped at Health Connect's 5000 limit.

## 0.0.21

* Bumped native iOS SDK dependency from `~> 0.13.0` to `~> 0.14.0`.
* Bumped native Android SDK dependency from `v0.10.0` to `v0.11.2`.
* **iOS: fixed sync loop** — full export no longer gets poisoned into an infinite re-upload of old data on first-upload failure. Anchor capture errors and outbox retry storms also fixed.
* **Historical sync banner**: example app now shows "Historical data sync in progress" with a live record count while the initial export runs, and keeps the screen awake until it completes (`wakelock_plus`).
* **New `getSyncStatus()` keys**: `initialExportDone` and `isSyncing` exposed on both platforms.

## 0.0.20

* Bumped native iOS SDK dependency from `~> 0.12.0` to `~> 0.13.0`.
* Bumped native Android SDK dependency from `v0.9.0` to `v0.10.0`.
* **Sync telemetry**: both iOS and Android SDKs now send diagnostic events (`sync_start`, per-type `sync_end`, `device_state`) to the `/logs` endpoint during initial full syncs.
* **Android: auto full export**: first sync now automatically runs as full export, matching iOS behavior.
* **Android: fixed OkHttp connection leaks** in sync uploads and log requests.

## 0.0.19

* Bumped native iOS SDK dependency from `~> 0.11.0` to `~> 0.12.0`.
* **Source device name**: health data payloads now include a human-readable device `name` field alongside existing source metadata (via iOS SDK 0.12.0).

## 0.0.18

* Bumped native iOS SDK dependency from `~> 0.10.0` to `~> 0.11.0`.
* Bumped native Android SDK dependency from `v0.8.0` to `v0.9.0`.
* **Smarter disconnect behavior**: transient network errors during token refresh no longer force user sign-out — only genuine authentication failures (401/403) trigger disconnect.
* Added Sentry error logging to the example app for disconnect events and sync failures.

## 0.0.17

* **Breaking: Foreground service type changed from `dataSync` to `health`** to comply with Google Play policy. Apps must update their Play Console FGS declaration from "Data Sync" to "Health" and remove any manual `<service android:foregroundServiceType="dataSync">` from their `AndroidManifest.xml` — the SDK now provides the correct declaration via manifest merge.
* Added `FOREGROUND_SERVICE_HEALTH` and `HIGH_SAMPLING_RATE_SENSORS` permissions to the plugin manifest.
* Updated README with Android foreground service requirements, Play Console declaration guide, and mandatory `setSyncNotification()` usage.
* Bumped native Android SDK dependency from `v0.7.0` to `v0.8.0`.

## 0.0.16

* Bumped native iOS SDK dependency from `~> 0.9.0` to `~> 0.10.0`.
* Bumped native Android SDK dependency from `v0.6.0` to `v0.7.0`.
* Fixed `isSignedIn` returning `true` after `signOut()` — Dart-side state is now always cleared in a `finally` block.
* Fixed Android `signOut()` hanging if native call throws — wrapped in `try-catch` with guaranteed `result.success()`.
* Added `setSyncNotification(title, text)` — customize the Android foreground service notification shown during background sync (no-op on iOS).

## 0.0.15

* Bumped native iOS SDK dependency from `~> 0.8.0` to `~> 0.9.0`.
* Bumped native Android SDK dependency from `v0.5.0` to `v0.6.0`.

## 0.0.14

* Bumped native iOS SDK dependency from `~> 0.7.0` to `~> 0.8.0`.

## 0.0.13

* Added `syncDaysBack` parameter to `startBackgroundSync()` — control how many days of history to sync.
* Added `setLogLevel()` API with `OWLogLevel` enum (`none`, `always`, `debug`).
* SDK logs are now auto-printed to the Dart console based on the log level (debug by default).
* Bumped native iOS SDK dependency from `~> 0.6.0` to `~> 0.7.0`.
* Bumped native Android SDK dependency from `v0.4.0` to `v0.5.0`.

## 0.0.12

* Bumped native Android SDK dependency from `v0.3.0` to `v0.4.0`.

## 0.0.11

* Fixed LLDB "overlapping Mach-O section" warnings (`__TPRO_CONST` / `__DATA_CONST`) on iOS <17 devices when built with Xcode 15+.
* Added `-ld_classic` linker flag in Podfile to force legacy Mach-O section layout.
* Bumped native iOS SDK dependency from `~> 0.5.0` to `~> 0.6.0`.
* Aligned iOS deployment target to 15.0 across all podspecs.

## 0.0.10

* **Android support** — the plugin now works on both iOS and Android.
* Android implementation uses the [Open Wearables Android SDK](https://github.com/the-momentum/open_wearables_android_sdk) via JitPack — the Flutter plugin is a thin wrapper, same as on iOS.
* Dual health provider support on Android: **Samsung Health** and **Health Connect** with runtime selection (`setProvider`, `getAvailableProviders`).
* Background sync powered by WorkManager with resumable sessions and incremental updates.
* Token auth with automatic 401 refresh + API key alternative.
* Updated example app with provider picker, invitation code flow, and live sync logs.

## 0.0.9

* Bumped native iOS SDK dependency from `~> 0.3.0` to `~> 0.4.0`.

## 0.0.8

* Bumped native iOS SDK dependency from `~> 0.2.0` to `~> 0.3.0`.

## 0.0.7

* **Breaking:** Replaced the embedded native iOS implementation with the [OpenWearablesHealthSDK](https://cocoapods.org/pods/OpenWearablesHealthSDK) CocoaPod (`~> 0.2.0`). The Flutter plugin is now a thin wrapper around the native iOS SDK.
* All HealthKit logic (authorization, background sync, anchored queries, data serialization, keychain storage) is now handled by the native SDK.
* Health data type authorization now uses the native `HealthDataType` enum instead of raw strings.
* No changes to the public Dart API — existing Flutter integrations continue to work without modification.

## 0.0.6

* Replaced `baseUrl` with required `host` parameter in SDK configuration
* Added refresh token handling with automatic token renewal on 401 errors
* Added invitation code flow support
* Improved sync resilience and error handling
* Removed `customSyncUrl` support

## 0.0.5

* Fixed example app default sync URL to use correct `/api/v1/` base path

## 0.0.4

* Fixed iOS sync endpoint URL - added missing `/api/v1/` prefix

## 0.0.3

* Changed sync endpoint URL from `/sdk/users/{user_id}/sync/apple/healthion` to `/sdk/users/{user_id}/sync/apple`

## 0.0.2

* Added repository and issue tracker URLs for pub.dev

## 0.0.1

* Initial release of Open Wearables Health SDK
* Background health data synchronization from Apple HealthKit (iOS)
* Secure credential storage using iOS Keychain
* Token-based authentication with automatic refresh support
* Incremental sync using anchored queries
* Resumable sync sessions for interrupted uploads
* Support for 40+ health data types including:
  - Activity: steps, distance, flights climbed, walking metrics
  - Heart: heart rate, resting heart rate, HRV, VO2 max
  - Body: weight, height, BMI, body fat percentage
  - Sleep: sleep analysis, mindful sessions
  - Workouts: all workout types with detailed statistics
  - And more...
