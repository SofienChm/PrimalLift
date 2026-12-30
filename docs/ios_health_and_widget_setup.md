# iOS: Apple Health and the home-screen widget

Status: **Apple Health enabled (2026-12-30)**, without a Mac: HealthKit turned on for the App ID `com.primallift.app`, App Store profile regenerated and `BUILD_PROVISION_PROFILE_BASE64` updated, `ios/Runner/Runner.entitlements` (HealthKit only) set as `CODE_SIGN_ENTITLEMENTS` of the Runner target, `healthKitEnabled = true`. Steps below marked done. **The widget is not enabled yet**: it needs App Groups in the App ID and profile, then `com.apple.security.application-groups` (`group.com.primallift.app`) added to `Runner.entitlements`, and a Mac for the extension target. Adding App Groups to the entitlements before the profile has it makes the TestFlight build fail at signing. Android needs none of this and works now.

Needs a Mac with Xcode, and the Apple Developer account. Never revoke or replace the shared Apple Distribution certificate (other apps use it): only the PrimalLift App IDs and profiles change.

## 1. Apple Developer portal

1. **Identifiers > App Groups**: register `group.com.primallift.app`.
2. **Identifiers > `com.primallift.app`**: enable **HealthKit** (done) and **App Groups** (select `group.com.primallift.app`). Not HealthKit Estimate Recalibration.
3. **Identifiers > new App ID** `com.primallift.app.GoalWidget` (the widget extension): enable **App Groups** (same group).
4. **Profiles**:
   - Edit the PrimalLift App Store profile (`com.primallift.app`) and re-generate it, so it includes the new capabilities. Download it.
   - Create an App Store profile for `com.primallift.app.GoalWidget`, with the same distribution certificate. Download it.

## 2. Xcode (open `ios/Runner.xcworkspace`)

1. **Runner target > Signing & Capabilities**: HealthKit is already there (`Runner/Runner.entitlements`). Add **App Groups** (`group.com.primallift.app`).
2. **File > New > Target > Widget Extension**, product name `PrimalLiftWidget`, bundle id `com.primallift.app.GoalWidget`, no Live Activity, no configuration intent. Minimum deployment: iOS 15.
3. Replace the generated Swift file(s) with `ios/PrimalLiftWidget/PrimalLiftGoalWidget.swift`; use `ios/PrimalLiftWidget/PrimalLiftWidget.entitlements` as the extension's entitlements (App Groups capability).
4. Keep the extension iPhone-only (`TARGETED_DEVICE_FAMILY = 1`), like the app.
5. Build and run on an iPhone: add the widget, open the app, log a set, check the widget.

## 3. Dart

Done: `healthKitEnabled = true` in `lib/features/health_sync/data/health_package_gateway.dart` (false hides Apple Health in You > Training on iOS, and the calories card shows the workout estimate only). Nothing else changes in Dart: reading calories already works on iOS (`ACTIVE_ENERGY_BURNED`, `STEPS`, `NSHealthShareUsageDescription` is set). Test it on an iPhone paired with an Apple Watch (the card should say "From your watch") and on one without (steps + estimate).

## 4. CI (`.github/workflows/ios-testflight.yml`)

The workflow installs one provisioning profile (`BUILD_PROVISION_PROFILE_BASE64`). With the extension it needs two:

1. Update secret `BUILD_PROVISION_PROFILE_BASE64` with the re-generated app profile.
2. Add secret `WIDGET_PROVISION_PROFILE_BASE64` (the extension's profile, base64).
3. Install the second profile like the first, and list both in `ExportOptions.plist` under `provisioningProfiles` (`com.primallift.app` and `com.primallift.app.GoalWidget`). The step that forces `PROVISIONING_PROFILE_SPECIFIER` on every target must set the extension's own profile on the extension target.

## 5. App Store Connect

- App privacy: declare **Fitness** data written to HealthKit, and active calories and steps read from it (not collected by us: read on the device for the calories card, never stored or sent).
- Review notes: explain that PrimalLift writes workouts to Apple Health and reads today's active calories and steps, each only after the user turns it on in You > Training > Apple Health.

## Android (already enabled, for reference)

- Play Console > App content > **Health apps** declaration: PrimalLift writes exercise sessions (`WRITE_EXERCISE`) and reads active calories (`READ_ACTIVE_CALORIES_BURNED`) and steps (`READ_STEPS`) of the current day, for the calories card on Home. Nothing is stored or sent.
- Health Connect links to the privacy policy through `HealthPrivacyActivity`; its URL is `privacy_policy_url` in `android/app/src/main/res/values/strings.xml`, a placeholder like `LegalLinks.privacyPolicy`: replace both before release.
