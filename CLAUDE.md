# PrimalLift — Project Rules for Claude

PrimalLift is a gym / workout tracking app for beginners, similar to Lyfta. iOS + Android, built with Flutter and Firebase. Offline-first.

> Status: foundation phase (project setup, auth, design system). Workout features are defined later in the "Workout features" section.

## 1. Product scope

- **Target user**: beginners. Prefer simple, guided UX over advanced options. Hide complexity by default.
- **Monetization**: free for now, but code must allow a future premium tier. Gate features behind an `EntitlementService` interface (always returns "free" for now). Do not hardcode paywall logic in UI.
- **Platforms**: iOS 15+ and Android 8+ (API 26+). Phone only, portrait locked. No tablet layouts. iOS is iPhone-only (`TARGETED_DEVICE_FAMILY = 1`, no `~ipad` keys): an iPad-capable app must support every orientation or Apple rejects the upload.
- **Languages**: English (default) and French. All user-facing strings go through `l10n` (ARB files). No hardcoded strings in widgets.
- **Units**: weight in kg (default) or lb, user-switchable. Body measurements in cm. Always store canonical units (kg, cm) in the database and convert only for display.
- **Region**: global release. Follow GDPR-level privacy everywhere.
- **Light app, data follows the account** (product owner goal): keep the install small (no bulky bundled media) and make everything a user with an account creates come back on a new phone.
- **Out of scope for now**: social features, native Apple Watch / Wear OS apps, tablet support, Arabic/RTL.

## 2. Tech stack (do not swap without asking)

| Concern | Choice |
|---|---|
| Framework | Flutter (stable channel), Dart null-safe |
| State management | Riverpod 3, hand-written providers (no `riverpod_generator`: it conflicts with Flutter 3.35) |
| Font | Inter (bundled in `assets/fonts/`, OFL license), never loaded from the network |
| Toolchain | Flutter 3.50.3 / Dart 3.14.3, installed side by side in `C:\tools\flutter-3.50.3` (the default `C:\tools\flutter` stays 3.35.4 for the owner's other apps; point the IDE's Flutter SDK path for this project at 3.50.3). Codegen: `build_runner` 2.17, `freezed` 4, `json_serializable` 6.15, `drift_dev` 2.36 (older ones crash on the 3.50 SDK). Upgraded because current Firebase plugins need Flutter ≥ 3.38 on iOS. Flutter 3.47+ deprecates `package:flutter/material.dart` in favour of `material_ui` / `cupertino_ui` (97 analyzer infos, migration not done yet: ask before adding those packages). Upgrading Flutter is a separate task: ask first |
| App ID | `com.primallift.app` (flavors add `.dev` / `.staging` suffixes) |
| Firebase init | Dart-only via `lib/firebase/firebase_options_<flavor>.dart` (not secret, committed). No `google-services.json` / plist files. Projects: `primallift-dev`, `primallift-staging`, `primallift-prod` |
| Android build | Gradle 9.5.0, Android Gradle plugin 9.3.1, Kotlin Gradle plugin 2.4.20 (minimums for Flutter 3.50: 9.3.1 / 9.1.1 / 2.4.10). `compileSdk = 37` (Health Connect's client library in the `health` plugin needs it; Flutter's default is 36, `targetSdk` stays Flutter's; SDK platform `android-37.0`). `MainActivity` extends `FlutterFragmentActivity` (Health Connect permission requests). AGP 9 needs `buildFeatures.resValues = true` (flavors set `app_name`); `android.builtInKotlin=false` and `android.newDsl=false` in `gradle.properties` were added by the Flutter migrator. Flavors `dev`/`staging`/`prod` in `android/app/build.gradle.kts`. Build: `flutter build apk --flavor dev -t lib/main_dev.dart` |
| Branding | Logo `assets/branding/logo.png` (owner's art recoloured to the brand: man and woman, "PrimalLift" wordmark, circle arc dark red → `#FF3B30` → `#FF9F0A` ending in an orange dot, dark background; chosen 2026-12-26). `app_icon.png` (iOS) and `app_icon_foreground.png` (Android adaptive, background `#0B0B0D`) feed `flutter_launcher_icons.yaml`. Splash is two transparent 1152 px layers: `splash_logo.png` (logo with an empty circle, the native splash) and `splash_arc.png` (arc + dot); `LoadingScreen` draws the arc from empty to full in 1.1 s (skipped with reduced motion) and the router holds `/loading` until `splashDoneProvider` is true. Regenerate with `dart run flutter_launcher_icons` and `dart run flutter_native_splash:create`, then check that `android:screenOrientation="portrait"` is still in `AndroidManifest.xml` (the tools remove it) |
| iOS flavors | Not configured yet. Bundle IDs registered in Firebase: `com.primallift.app(.dev/.staging)`. To be done with Xcode schemes/xcconfig and verified in CI (macOS runner) |
| Navigation | go_router |
| Models | freezed + json_serializable |
| Local DB (source of truth) | Drift (SQLite) |
| Backend | Firebase: Auth, Firestore, Cloud Functions, Remote Config (update popup), App Check, Analytics, Crashlytics |
| Media storage | Exercise photos are bundled in the app (decided by the user). Cloudflare R2 for exercise videos (built): public bucket `primallift-media`, base URL `mediaBaseUrl` in `lib/data/media/media_providers.dart` (r2.dev for testing; switch to a custom domain before release). Profile photos: not built, private buckets + server-side signed access to decide |
| Notifications | `flutter_local_notifications` (all local, no push server) |
| Health sync | `health` 14.0.0 (HealthKit + Health Connect) |
| Home-screen widget | `home_widget` 0.11.0 (Android `AppWidgetProvider`, iOS WidgetKit extension) |
| Charts | fl_chart |
| Lint | `very_good_analysis` |
| Env/flavors | `dev`, `staging`, `prod` flavors, one Firebase project each |
| CI/CD | GitHub Actions, deploy iOS to TestFlight, Android to internal testing. iOS: `.github/workflows/ios-testflight.yml` (no Fastlane, same approach as the owner's other apps), builds prod `com.primallift.app` from `lib/main_prod.dart` on push to `main` or manual run. Signing reuses the team's existing Apple Distribution certificate (never revoke it: other apps use it) with a PrimalLift App Store profile; secrets `APPSTORE_KEY_ID`, `APPSTORE_ISSUER_ID`, `APPSTORE_PRIVATE_KEY`, `BUILD_CERTIFICATE_BASE64`, `P12_PASSWORD`, `BUILD_PROVISION_PROFILE_BASE64`, `KEYCHAIN_PASSWORD`, `TEAM_ID`. Works end to end (first TestFlight build installed on 2026-12-15; App Store Connect app "PrimalLift", Apple ID 6847166244, SKU `primallift`, internal testing group). Upload uses `xcrun altool` directly and fails the job when Apple rejects the build (the `apple-actions/upload-testflight-build` action reported success on a rejected build). Build number = GitHub run number. Signing certificate and App Store profile expire 2027-10-01: renew both and update the secrets (here and in the owner's other apps) before then. Apple requires the iOS 27 SDK (Xcode 27) for uploads from April 2027 (warning ITMS-90725): move CI to a runner with Xcode 27 before then. `ios/Podfile` is committed (iOS 15). Swift Package Manager is on: the Firebase iOS SDK pinned by `firebase_core` (12.19.3) is not fully published to CocoaPods; plugins without SPM support still use CocoaPods. Do not add a `$FirebaseSDKVersion` override. All FlutterFire plugins must come from the same FlutterFire release: their Swift packages pin one exact firebase-ios-sdk (13.1.1 for `firebase_core` 5.1.0), and a plugin from a newer release breaks package resolution in the iOS build (`cloud_functions` is pinned to 7.0.1 for this reason; 7.2.0 needs 13.3.0). Upgrade them together |

## 3. Architecture

Feature-first, layered. Dependencies point inward: presentation → domain ← data.

```
lib/
  main_dev.dart / main_staging.dart / main_prod.dart
  app/                 # app widget, router, theme, bootstrap
  core/                # shared: errors, utils, constants, widgets, l10n helpers, units
  data/                # shared infra: drift database, firebase clients, sync engine
  features/
    auth/
      data/            # repositories impl, data sources, DTOs
      domain/          # entities, repository interfaces, use cases
      presentation/    # screens, widgets, controllers (Riverpod)
    onboarding/
    profile/
    settings/
    exercises/
    workouts/
    routines/
    history/
    progress/
    measurements/
    achievements/
    health_sync/
    notifications/
test/                  # mirrors lib/
integration_test/
functions/             # Firebase Cloud Functions (TypeScript)
```

Rules:
- Domain layer has **no Flutter or Firebase imports**. Pure Dart.
- UI never calls Firebase or Drift directly. It goes through providers → repositories.
- **Offline-first**: Drift is the source of truth. UI reads from Drift. A sync engine pushes/pulls to Firestore in the background. Writes must succeed offline.
- Sync conflict policy: **last write wins** using `updatedAt` (UTC) per document. Use soft deletes (`deletedAt`) so deletions sync.
- Every synced entity has: `id` (UUID v4, client generated), `createdAt`, `updatedAt`, `deletedAt?`, `userId`.
- Features must not import from other features' `data/` or `presentation/`. Share via `domain/` or `core/`.

## 4. Auth and guest mode

- Methods: email/password, Google, Apple (Apple is mandatory on iOS since Google is offered).
- **Guest mode** uses Firebase anonymous auth. Guests log everything **locally only**. No cloud sync until they create an account.
- Upgrading a guest uses `linkWithCredential` so the UID and local data are kept. Never recreate the user.
- Prompt guests to create an account at natural moments (after first workout, in profile), never block the app.
- **Account deletion (built)**, required by Apple: You > Account > Delete account. Account users retype their password (`reauthenticateWithPassword`); guests confirm only. The callable Cloud Function `deleteAccount` (`functions/src/index.ts`, TypeScript, Node 22) refuses an account user whose sign-in is older than 5 min, then deletes `users/{uid}/**` (`recursiveDelete`) and the Auth user. Storage is not used yet: delete the user's files there once it is. The app holds the sync (`SyncScheduler.hold/release`) so nothing is re-uploaded, then `LocalDataWiper` erases the device (all Drift tables, all SharedPreferences, profile photos) and turns telemetry off. Orchestration in `lib/app/account/` (`AppAccountActions`, wired by `accountActionsLink` in `feature_links.dart`); the You tab sees only `AccountActions` (profile domain). Deploy per project: `firebase deploy --only functions --project primallift-<flavor>` (Blaze plan). Function tests: `cd functions && npm test`.
- **Data export (built)**, GDPR: You > Privacy > Export my data builds JSON on the device (`buildDataExport`: profile without photo, settings, active program, live workout sets in kg) and opens the share sheet (`share_plus`). Works offline and for guests (decided by the user instead of a Cloud Function).
- **Legal links (built)**: Privacy policy and Terms of use in You > Privacy open `LegalLinks` (`lib/core/constants/legal_links.dart`, `url_launcher`). The URLs are placeholders: the owner must provide the real pages before release.
- **Profile photo (built)**: tapping the avatar on the You tab opens Take photo / Choose from gallery / Remove photo (`image_picker` 1.2.2, resized to 512 px, JPEG 85). Stored **on the device only** in `<app documents>/profile_photos/` via `ProfilePhotoStore` (`path_provider` 2.1.5); `UserProfile.photoFile` keeps the file name only (the app folder can move on iOS updates). Not uploaded yet: the photo will go to R2 together with exercise media (decided). The rest of the profile is synced (see 6). Account deletion, when built, must also delete these files. iOS camera/photos permission texts are in `Info.plist` (English only for now).
- Require re-authentication before deletion and email change.

## 5. Design system

- **Dark mode first** (Lyfta-like). Light theme is secondary but must work.
- Colors (define once in `core/theme/`, never inline hex in widgets):
  - Background `#0B0B0D`, surface `#16161A`, elevated surface `#1F1F25`
  - Accent / primary `#FF3B30`
  - Text primary `#FFFFFF`, secondary `#A1A1AA`
  - Success `#34C759`, warning `#FF9F0A`, error uses accent-safe variant
- Use Material 3 with a custom `ThemeData`. Access colors via `Theme.of(context)` / theme extensions only.
- Spacing scale: 4, 8, 12, 16, 24, 32. Radii: 12 (cards), 24 (popups and bottom sheets, `AppSpacing.radiusDialog`), 999 (pills). Define as constants.
- Popups: always `AppDialog` / `showAppDialog` / `showConfirmDialog` (`lib/core/widgets/app_dialog.dart`: icon badge, centred title and text, full-width stacked buttons with the main action on top, fade and zoom in), never a bare `AlertDialog`. Use `AppDialogTone.destructive` for delete, discard and stop. Bottom sheets, snackbars (floating) and date/time pickers get their look from the theme.
- Typography: one font family (propose and confirm before adding), defined in the theme.
- Min touch target 48×48. Respect system text scale and accessibility labels (`Semantics`).
- No logo yet: use a text wordmark "PrimalLift" until a logo is provided. Do not generate or invent brand assets.
- Exercise media: short looping animations (Lottie/MP4), lazily loaded and cached on device.
  - **Exercise media (built)**, found by exercise id (layout and full list for the owner: `docs/exercicestructre.md`). **Photos are bundled**: `assets/exercises/images/<muscle>/<id>.webp`; found by file name in any subfolder (`indexExerciseMedia`, `exercisePhotosProvider` over the asset manifest), so adding the file is enough, shown from the next build. A new subfolder must be listed in `pubspec.yaml` (Flutter assets are not recursive). `ExerciseMedia` shows that photo > older bundled `Exercise.image` > muscle icon. **Videos**: a bundled `assets/exercises/videos/<muscle>/<id>.mp4` (`exerciseBundledVideosProvider`, temporary choice of the owner, about 0.4 MB each) is played first; otherwise the R2 copy `exercises/videos/<id>.mp4` (flat, `exerciseVideoPath`), no app update needed. Moving a video to R2 = upload it, delete the bundled file. A test checks every bundled photo/video is `.webp`/`.mp4` named after an exercise id, with no id twice. Chest, back, biceps (2026-12-26), quadriceps, triceps (2026-12-27), shoulders, forearms, hamstrings, hips (glutes), waist (abs) and neck (2026-12-28) exercises from the owner's media are all in the seed with their photo and video (neck has photos only). Media folders keep the owner's names (`hips/`, `waist/`), the seed uses the muscle groups. Same-exercise duplicates (a second angle, a female/male copy, the `calves/` and `upper arms/` folders that copied biceps/triceps) are set aside in `media_originals/`. Original JPGs are kept in git-ignored `media_originals/`. `MediaCache` (`lib/data/media/`, no extra dependency) downloads each video once into the app cache folder, reuses it for a day, then revalidates with its ETag (replaced files update, removed files disappear); missing files are remembered for a day; offline uses the local copy. In the set logger the play badge appears once the video is downloaded; `ExerciseVideoDialog` plays the local file (muted, looping, tap to pause, `video_player`).
- Muscle filters: standard groups (chest, back, shoulders, arms, core, legs, glutes, cardio, full body) plus a tappable SVG body map (front/back).

## 6. Workout features (to be defined)

MVP direction: workout logging (sets/reps/weight/rest timer), own exercise library, routines/templates, history, progress charts, body measurements, PR badges. Details are TBD. **Do not implement workout features beyond what is explicitly specified in this section.** Ask first.

- **Set logging (built)**: Workout tab shows the exercise grid (2 per row) filtered by muscle. Tapping an exercise opens a full page (`/exercise-log/:exerciseId?day=yyyy-MM-dd`, outside the shell) for the selected calendar day: rows of weight × reps, "Add set" copies the previous row, Save replaces that exercise's session for the day. "Last time" shows the previous session; empty fields show its values as hints. The Workout tab lists what was logged on the selected day (week strip + date picker to go back to any date). Future days cannot be logged. Storage: Drift table `workout_sets` (one row per set, `day` as local `yyyy-MM-dd`, weight in kg, soft deletes), via `WorkoutRepository`.
- **Cloud sync (built)**, only for account users (guests stay local; their data uploads after upgrade, same uid). Each sync downloads first, then uploads; last write wins on `updatedAt`; reads by `serverUpdatedAt` + doc id cursor. Firestore offline cache is off (the device stores are the cache). `SyncScheduler` runs on sign-in, 2 s after local edits, on app resume, and retries with backoff. Wiring in `lib/app/sync.dart` (`SyncHost` in `bootstrap`). Rules in `firestore.rules` (account owner only, fields validated, no hard deletes). Dep: `cloud_firestore` 7.1.0.
  - Workout sets: `users/{uid}/workout_sets/{id}`, `WorkoutSetSync` (Drift rows with `pendingSync`, cursor in Drift `sync_cursors`, schema v2).
  - Routines: `users/{uid}/routines/{id}`, `RoutineSync` (same rules; Drift table `routines`, schema v3). The scheduler's pending count is the sum of both tables (`sumOfLatest`).
  - Profile (without photo), settings (unit, theme, language, rest, home equipment, weekly goal; consent and one-time prompts stay per device) and active program: `users/{uid}/state/{profile|settings|program}`, `DocSync`. Values stay in SharedPreferences; repositories record edits in `DocSyncMarks`; one `SyncedDoc` adapter per feature in its `data/`. Settings are per device and follow the signed-in account; a value never synced with an account loses to its cloud copy.
- Exercise library: our own content. Bundled versioned JSON seed + R2 media. Works offline.
- **Library tab (built)**: only what the user built: custom programs, then My routines (no tabs since 2026-12-31). Browsing exercises moved to Explore > Exercises.
- **Explore tab (built, redesigned 2026-12-31)**: two tabs under the title (`DefaultTabController`): **Programs** (the bundled programs) and **Exercises**: search field (`exerciseQueryProvider`, `searchExercises`: English or French name, every word must match, case, accents and hyphens ignored) and, when not searching, a 3-column grid of the muscle groups that have exercises (`SliverMuscleGroupsGrid`, the existing body SVG icons shown large; the inspiration app's anatomy drawings must not be copied). A group opens `/muscle/:group` (`MuscleExercisesScreen`): the muscle carousel (switches group, tapping the selected one shows all) and the 2-column exercise grid. Tapping an exercise opens the exercise page.
- **Exercise page (built)**: `/exercise/:exerciseId` (outside the shell; `?from=log` hides its log button). Tabs **About | History | Progress** (2026-12-31): History (`ExerciseHistoryView`, pure `exerciseHistory`) lists every day the exercise was logged, newest first, sets as weight × reps with a trophy on PR sets; Progress is the chart (`ExerciseProgressView`, also `/exercise-progress/:id` from the logger). Both come from workouts, which depends on exercises, so the router passes them into `ExerciseDetailScreen`. About: Photo with play badge for the video, muscles worked (primary + secondary), equipment, "How to do it" steps, tips, "Log this exercise" (logger for today) and Progress. The set logger has an info button that opens it. Guides are bundled in `assets/exercises/exercise_guides_v1.json` (`ExerciseRepository.getGuides`, `ExerciseGuide`: secondaryMuscles, steps and tips per language; an exercise without a guide shows "coming soon"). **The 475 guides are AI drafts awaiting the owner's approval** (review list: `docs/exercise_guides_review.md`, ambiguous entries first): do not present them as approved, and update the file's `status` once approved. A test checks every exercise has a complete en/fr guide.
- Rest timer: scheduled local notification so it fires when the app is backgrounded or killed.
- PR detection runs locally from history. Achievements: PR badges and workout-count badges (below), nothing else for now.
- **Workout badges (built)**, decided by the user: one badge per training-day count, **1, 10, 25, 50, 100, 250** (`workoutMilestones`). Derived from `WorkoutRepository.watchTrainingDays` (now `trainingDaysProvider` in `workout_log_providers.dart`, shared with Home), never stored; dated by the training day that reached it. You > Training > Badges ("N of 6 earned") opens `/badges` (earned date or progress bar). Domain: pure `workoutBadges` (`features/achievements/`).
- **Health sync (built)**, decided by the user: writes a strength workout per training day to Health Connect / Apple Health; reading is limited to today's active calories and steps for the calories card (below). You > Training > Health Connect / Apple Health (`/health`): explanation, "Save my workouts" switch (asks permission; refused: stays off and explains), "Get Health Connect" when it is missing. Per device (`health_sync_enabled` and the tracked day in SharedPreferences, not synced). The app does not time workouts, so the workout runs from the first save seen today (minus 1 min) to the latest save; only today is written (a past day logged later has no real time); one workout per day, rewritten with a sync id `primallift-yyyy-MM-dd` and an increasing version, deleted when today's sets are all removed. `HealthSyncHost` (around the main shell, listens through the `ProviderContainer` because Riverpod pauses a covered route's widget listeners) writes 2 s after the last change. Domain: pure `planHealthSync` (`features/health_sync/`). **iOS enabled 2026-12-30** (`healthKitEnabled = true`; HealthKit on the App ID, profile regenerated, `ios/Runner/Runner.entitlements` with HealthKit only; not yet tested on an iPhone): `docs/ios_health_and_widget_setup.md`. Android: `WRITE_EXERCISE`, `READ_ACTIVE_CALORIES_BURNED`, `READ_STEPS`, Health Connect queries, `HealthPrivacyActivity` opens `privacy_policy_url` (placeholder in `res/values/strings.xml`, keep in step with `LegalLinks`); needs the Play Console health declaration before release.
- **Calories (built)**, decided by the user (2026-12-28): a card on Home shows today's **active** calories (base metabolism excluded) and their source; the day summary shows the workout estimate ("Calories (estimate)"). Mix (`combineDayCalories`, pure, `features/health_sync/domain/day_calories.dart`): 1) a wearable recorded calories (device model contains "watch"/"band", or a fitness-band app such as Fitbit or Garmin): only its count, which includes the workout; 2) otherwise the phone's calories (or steps × 0.0005 kcal × body kg) **outside** the workout window, plus the estimate; 3) otherwise the estimate alone. Several apps for the same data: the app with the highest total wins (never summed); PrimalLift's own records are ignored. Estimate (`estimateWorkout`, `workouts/domain/calorie_estimate.dart`): kcal = MET × body kg × hours, MET **5** with any weighted set, **3.5** bodyweight only (approved by the user); duration = sets × (45 s + rest setting); the window ends at the last save (`WorkoutSet.savedAt` = Drift `updatedAt`). No body weight in the profile: no estimate, the card asks for it. Reading is a second switch on `/health` ("Show my calories on Home", own read permission, `health_calories_enabled` per device), separate from writing; read on Home open and app resume, never stored, synced or exported. Body weight reaches Workouts through `bodyWeightKgProvider` (overridden in `feature_links.dart`). iOS reads too (`healthKitEnabled` is on).
- **Home-screen widget (built)**, decided by the user: weekly goal and streak ("2 / 3 days this week", "🔥 4-week streak"), tap opens the app. `GoalWidgetHost` (`lib/app/`, around the main shell) publishes `GoalWidgetContent` (texts for this week, next week and later, so it stays right when the app is not opened; keys shared with the native code) through `HomeWidgetGateway`. Android: `GoalWidgetProvider.kt`, `res/layout/goal_widget.xml`, refresh every 3 h; built and working. iOS: `ios/PrimalLiftWidget/PrimalLiftGoalWidget.swift` (App Group `group.com.primallift.app`), **not in the Xcode project yet**: needs a Mac, an App ID and a profile for the extension and CI changes (`docs/ios_health_and_widget_setup.md`). Account deletion clears the widget.
- **Update popup (built)**, decided by the user (2026-12-28): when Firebase Remote Config announces a store version newer than the installed one (`package_info_plus`), a dismissible popup shows "A new version is available", the version and the "What's new" text in the app's language (English fallback), with Later / Update (opens the App Store or Play Store page, `StoreLinks`). Optional only, never forced. Shown once per version per device (`update_popup_shown_version` in SharedPreferences, recorded when shown). Checked on start and on every app resume by `UpdateHost` (around the main shell, so never over onboarding or sign-in); offline or an invalid value shows nothing. Remote Config parameters, set in each Firebase project after a store release: `latest_version` (version name like `1.4.0`, no build number; empty = no popup), `update_notes_en`, `update_notes_fr` (plain text, line breaks kept). Fetched at most once an hour (every time in debug builds). Deps: `firebase_remote_config` 7.0.1 (pinned with the FlutterFire release), `package_info_plus` 10.2.2. Feature: `lib/features/app_update/` (pure `updateToShow`, `compareVersions`).
- **Usage analytics (built)**, decided by the user (2026-12-29: "see how much users use the app and where they click"): Firebase Analytics, on by default, turned off by the user in You > Privacy (`AppSettings.analyticsConsent`, default true, per device; active users, sessions and engagement time are automatic). Screens: `trackScreens` (`lib/app/screen_tracking.dart`) sends a `screen_view` for every screen and tab, named by its route without ids (`/exercise-log`, `/routine/edit`). Events, all listed in `AnalyticsEvent` (`lib/core/analytics/analytics.dart`): `update_popup_shown/later/update` (version), `guest_start`, `sign_up` / `login` / `guest_upgraded` (method), `exercise_logged` (exercise_id, sets), `personal_record` (exercise_id), `rest_timer_started`, `program_started` (program_id), `routine_created` (exercises) / `routine_deleted`, `health_sync_enabled` (kind workouts/calories), `reminders_enabled`, `weekly_goal_set` (days). Parameters are ids, counts and types only: never names, emails, weights, calories, body data or typed text. Features log through `analyticsProvider` (`NoAnalytics` by default, so tests send nothing; `FirebaseAnalyticsService` in `bootstrap`). Tests: `FakeAnalytics` in `test/helpers/`.
- **Programs (built)**: Explore > Programs lists bundled read-only programs (`amateur`, `fullBody`, `upperLower`, `pushPullLegs`; **`amateur` is a draft awaiting the owner's approval**: 3 days/week, Day A leg press, machine chest press, lat pulldown, glute bridge, plank 20 s; Day B leg extension, lying leg curl, seated cable row, dumbbell shoulder press, dead bug; 3 × 10–12) with a Mon–Sun schedule and per-exercise targets (sets × rep/seconds range). The user follows one program (`ActiveProgram`, in shared_preferences for now). Home shows today's session; tapping an exercise opens the set logger.
- **Custom routines (built)**, decided by the user: the Library tab's "My programs" half shows "My routines" under the custom programs (moved from Explore on 2026-12-30; empty state invites to create one). A routine = name (≤ 40) + ordered exercises (≤ 20, no duplicates), each with a target like the programs (`ProgramExercise`: sets × min–max reps, or seconds; default **3 × 8–12 reps**, limits in `TargetLimits`). Not scheduled: no weekdays, Home keeps showing the active program. Pages: `/routine/:id` (tap an exercise → logger for today with `?routine=<id>`, so the overload tip uses the routine's target via `routineTargetProvider`, overridden in `feature_links.dart`), `/routine/:id/edit` and `/routine-edit` (new; a `RoutineDraft` in `extra` prefills it). Editor: name, add from a searchable picker, tap an exercise to edit its target (bottom sheet), remove, drag handle to reorder; leaving with changes asks first. A program day has "Save as my routine" (opens the editor prefilled, nothing saved until Save). Delete is soft, after confirmation. Domain: `Routine`, `RoutineDraft`, `TargetEdits` (pure). Storage: Drift `routines` (exercises as a JSON column, `routine_codec.dart`, lenient decoding), synced (see Cloud sync) and included in the data export.
- **Custom programs (built)**, decided by the user (2026-12-30): a custom program = name (≤ 40) + ordered group of the user's own routines (≤ 10, no duplicates), e.g. Day A / Day B / Day C. It refers to routines by id: editing a routine changes every program using it; a deleted routine just disappears from its programs (`CustomProgram.routinesFrom`) and is dropped on the next save. Not scheduled, not followed on Home. Library > My programs lists them; pages `/custom-program/:id` (numbered routines, tap → routine page; edit; delete, soft, after confirmation, routines kept), `/custom-program/:id/edit` and `/custom-program-edit` (name, add from a routine picker sheet, remove, drag to reorder; leaving with changes asks first). Domain: `CustomProgram`, `CustomProgramDraft` (pure, `features/routines/domain/`). Storage: Drift `custom_programs` (routine ids as a JSON column, schema v4), synced to `users/{uid}/custom_programs/{id}` by `CustomProgramSync` (same rules as routines), in the data export. Analytics: `custom_program_created` (routines), `custom_program_deleted`.
  - **Sharing with a code (built, PR 2)**: the program page's Share button (account users; guests get "Create an account to share" → `/sign-up`; gated by `EntitlementService.canUse(GatedFeature.shareProgram)`, `lib/core/entitlements/`, always free for now) shows what is shared and a "Name shown with the program" field prefilled from the profile (`sharerNameSuggestionProvider`), then publishes a frozen copy (`SharedProgram.snapshot`: program name, live routines with exercises and targets, optional sharer name; no history, no account data) to Firestore `shared_programs/{code}` and opens the share sheet with a message holding the code (`shareTextProvider`, `share_plus`). Code: 6 characters from `23456789ABCDEFGHJKLMNPQRSTUVWXYZ` (`share_code.dart`), drawn with `Random.secure`, published in a transaction that refuses a taken code (up to 5 draws). The device remembers code + content fingerprint per program (`ShareRecordStore`, SharedPreferences `shared_program_codes`, not synced): an unchanged program reuses its code ("Send again"), a changed one gets a new code and the old one is deleted; the program page shows "Shared · code X" with copy, Send again and Stop sharing (deletes the cloud copy). Receiving: Library > My programs > "Add from code" (input normalized, lower case/spaces/dashes accepted) → `/shared-program/:code` preview (name, sharer, numbered routines with exercises; not found / offline + retry) → "Add to my library" copies the routines and the program as new items of the user's own (`ProgramSharingActions.addToLibrary`); a shared copy never updates. Guests can add. Rules: any signed-in user (guests too) may `get` one code, nobody may `list`, account users create with `ownerId` = their uid, no updates, owner deletes. `deleteAccount` also deletes the user's `shared_programs`. Repository wiring in `feature_links.dart` (`sharedProgramRepositoryProvider`, `canShareProgramsProvider` from auth, Firestore through `firestoreProvider` in `lib/app/sync.dart`). Analytics: `program_shared` / `program_imported` (routines count).
  - **Links (built, PR 3)**: the share message also holds `https://<host>/p/<code>`; host per flavor (`AppFlavor.programLinkHost`: `primallift-<flavor>.web.app`, injected as `programLinkHostProvider` in `bootstrap`; null in tests = code only). Phones with the app open it (Android App Links: `autoVerify` intent filter in `AndroidManifest.xml`, host from the flavor's `programLinkHost` manifest placeholder; iOS Universal Links: `applinks:primallift-prod.web.app` in `Runner.entitlements`, prod only like the iOS build); Flutter's deep linking hands `/p/<code>` to go_router. `AppRedirect` (`lib/app/app_redirect.dart`, the router's pure redirect) keeps a link opened before the user is in the app (session loading, welcome, sign-in/up) and opens `/library/shared-program/<code>` once they are (the preview sits above the Library tab, so back goes there); an invalid link lands on Home. Without the app: static page `hosting/public/p/index.html` (Firebase Hosting, `firebase.json`, rewrite `/p/**`; EN/FR by browser language, shows the code with copy and the store button of the phone; no cookies, analytics or network request). The same `hosting/public` is deployed to each project: `firebase deploy --only hosting --project primallift-<flavor>`. `.well-known/assetlinks.json` lists the three Android packages with the debug key's SHA-256 (release builds are debug-signed for now): **add the Play App Signing SHA-256 for `com.primallift.app` before release**. `.well-known/apple-app-site-association` lists `TK6V4R8SY5.com.primallift.app` (team id). Associated Domains is on the App ID and in the App Store profile (regenerated 2026-12-31, secret `BUILD_PROVISION_PROFILE_BASE64`). Firebase Dynamic Links is shut down: do not use it.
- **Weekly goal and streak (built)**, decided by the user: goal = training days per week (`AppSettings.weeklyGoal`, 1–7, default **3**, synced; You > Training > Weekly goal). A training day = any local day with at least one live set (`WorkoutRepository.watchTrainingDays`). Streak = consecutive weeks (Monday first) meeting the goal; the current week counts once met and never breaks the streak while in progress; the current goal applies to past weeks (not stored per week). Derived, never stored. Home's week card shows "N more days to reach your goal" / "Weekly goal reached!", the "Workouts x / goal" stat (no longer the program's days) and an "N-week streak" chip. Domain: pure `goalProgress` (`workouts/domain/weekly_goal.dart`).
- **Workout reminders (built)**, decided by the user: You > Training > Workout reminders (`/reminders`): on/off, weekdays, one time (default Mon/Wed/Fri 18:00, off). Per device (`workout_reminders` in SharedPreferences, not synced). Turning on asks notification permission (refused: stays off with an explanation). Scheduled as one-off local notifications at absolute instants for the next 28 days (`upcomingReminders`, ids 2000–2027; rest timer is 1001), so DST is handled without a time zone package; `ReminderHost` (around the main shell) reschedules on settings or language change and on every app resume. Android restores them after reboot (`ScheduledNotificationBootReceiver`, `RECEIVE_BOOT_COMPLETED`). Fires even if the user already trained that day. Account deletion cancels them. Feature: `lib/features/notifications/`.
- **Home shortcuts (built, 2026-12-31)**: under Home's first card (today's session, or "Follow a program" with Browse programs only), a carousel showing 2.5 cards (`HomeShortcutsCarousel`): No program (→ Workout tab, free logging), Amateur (→ `/program/amateur`), Home workout, Create program (→ `/custom-program-edit`).
- **Home workout (built)**: a carousel card on Home opens `/home-workout` (outside the shell). First visit: the user ticks the equipment they own (dumbbells, resistance bands, kettlebell, pull-up bar, bench/chair) or "No equipment" (exclusive with the others). Saved in `AppSettings.homeEquipment` (null = never chose, empty = bodyweight only), editable via "Change" (`/home-workout/equipment`). Then a muscle-filtered grid (own filter state, not shared with the Workout tab) of exercises doable with that equipment; tapping one opens the set logger for today. Each exercise lists its required `Equipment` (all needed; empty = bodyweight; `gym` = machines/barbells, never shown at home). Seed is `exercises_v2.json` (25 home exercises added, ids match `docs/exercise_media_checklist.md`, no pictures yet). Domain: pure `filterByEquipment`.

### 6.1 Next features (spec agreed, build in this order, one PR each)

There is no "workout session" entity: a workout is all sets logged on one local day. Keep it that way unless asked.

**A. Rest timer (built)**
- In the set logger, each set row gets a "done" check button (min 48×48). Ticking a row starts the rest timer; it is UI state only, not stored.
- Timer is a bottom bar on the logger: countdown, −15 s / +15 s, Skip. One timer at a time; ticking another row restarts it.
- Default duration comes from settings (`restSeconds`, default **90 s** as decided by the user, editable in You > Preferences, 30–300 s by 15 s).
- When the timer ends: local notification + vibration if the app is backgrounded or killed; in-app, a short haptic and the bar turns to "Rest over". Cancel the scheduled notification on Skip, restart, or leaving the logger.
- Notification permission is requested the first time a timer starts, with an explanation; if denied, the in-app timer still works.
- Domain: pure `RestTimer` state (start, adjust, skip, remaining at `Clock.now()`), computed from an end timestamp, not a ticking counter, so it survives the app being paused.
- Deps: `flutter_local_notifications`, `timezone`. The alert is scheduled only while the app is backgrounded (cancelled on resume), so there is never a double alert. Android: exact alarm only if the system already grants it (never prompted), else inexact; requires core library desugaring.
- Tests: `RestTimer` unit tests with a fake clock; widget test for the bar (start, ±15 s, skip, end state).

**B. PR detection (built)**
- Computed locally from `workout_sets`, never stored (derived data, no sync needed).
- PR types per exercise: **weight PR** (heaviest `weightKg` with reps ≥ 1) and **rep PR** (more reps than ever before at a weight ≥ that weight). A set is a PR only if it beats every set on strictly earlier days. First-ever session of an exercise yields no PR.
- Domain: pure `PrDetector` in `features/workouts/domain/`, input = history + the day's sets, output = list of `PersonalRecord` (exerciseId, type, set, previous best).
- At most one record of each type per exercise per day (the heaviest qualifying set). Weights compared with a small epsilon (lb→kg float noise).
- UI: Save shows "New personal record!" in the snackbar (Save closes the logger); reopening a day shows a trophy on the PR set rows (hidden once rows are edited); the Workout tab day list shows a "PR" pill. Data: `WorkoutRepository.watchExercisesUpTo`, providers `dayPrsProvider` / `exercisePrsProvider`.
- Tests: `PrDetector` unit tests (first session, ties are not PRs, soft-deleted sets ignored, lb display does not change detection).

**C. Day summary (built)**
- Route `/day-summary?day=yyyy-MM-dd` (outside the shell). Opened from a "Summary" button in the Workout tab when the selected day has sets, and automatically after saving the last remaining exercise of today's program session.
- Shows: exercises done, total sets, total reps, total volume (Σ weight × reps, displayed in user unit), PRs of the day (from B), and per exercise the change in volume vs. its previous session (↑/↓/=).
- No duration (not tracked).
- Guest + first summary ever: show the existing "create an account to keep your data" card (non-blocking).
- Domain: pure `DaySummary.from(history, day)` (history = the day's exercises up to that day, from `watchExercisesUpTo`). Bodyweight exercises compare total reps instead of volume. A lower day is shown neutral grey, never red.
- The logger pops with `true` when the exercise has sets after saving; Home uses it to open the summary. Guest card shown once (`AppSettings.summaryGuestPromptShown`). `GuestCard` now lives in `core/widgets/`.
- Tests: unit tests for the summary maths (kg storage, lb display); widget test for empty, loaded, and guest states.

**D. Progress charts (built)**
- From the set logger, a "Progress" action opens `/exercise-progress/:exerciseId`.
- One line chart, metric switch: **best weight** per day (default), **total volume** per day. Range switch: 1 M / 3 M / all. Values in the user's unit.
- Empty state when fewer than 2 sessions.
- Data: reuses `WorkoutRepository.watchExercisesUpTo` (live), domain `ExerciseProgress` (pure). Bodyweight-only exercises chart **most reps** / **total reps** instead of weight/volume. Default range 3 M; a range with < 2 sessions shows a hint. Header shows latest value and change since the first point of the range. Entry: chart icon in the logger app bar.
- Dep: `fl_chart` 1.3.2.
- Tests: repository test (in-memory Drift), unit tests for the series builder, widget test for empty and loaded states.

**E. Progressive overload hint (built)**
- Only for exercises of the active program (they have a target range).
- In the set logger, a one-line hint under "Last time": if every set of the last session reached the top of the target range, suggest adding weight; otherwise suggest aiming for more reps at the same weight.
- Increment decided by the user: **+2.5 kg** (**+5 lb** in lb), added to the last working weight rounded to 0.5 in the display unit. Working sets = sets at the last session's heaviest weight; "top reached" = at least `target.sets` of them at `target.max` reps. Bodyweight at the top: no tip.
- Wording (approved): "You hit {reps} reps on every set last time. Try {weight} today." / "Aim for one more rep per set at {weight}." / bodyweight: "Aim for one more rep per set than last time."
- Cross-feature wiring: `programTargetProvider` (workouts) is null by default and overridden in `lib/app/feature_links.dart` from the active program (`Program.targetFor`), because Explore already depends on Workouts.
- Hint is advice only: it never pre-fills fields (hints from last time stay as they are).
- Domain: pure `OverloadAdvisor` (last session + `ProgramExercise` → `Advice`).
- Tests: unit tests for each branch, seconds-based targets (no hint), no previous session (no hint).

**Deferred (ask before building):** calendar and muscle heatmaps, milestones beyond PRs, body measurements, progress photos, plate calculator, warm-up sets.

## 7. Privacy and security

- Health and body data is sensitive. Collect the minimum, explain why, and never share with third parties.
- Usage analytics is **on by default** and the user turns it off in You > Privacy (owner's decision, 2026-12-29, knowing that EU/UK law generally asks for consent first; the privacy policy and store privacy labels must disclose it). Crash reporting stays opt-in (off until the user turns it on). Respect the switches immediately.
- Never log PII, tokens, or health values in logs or analytics events.
- Firestore Security Rules: users can only read/write `users/{uid}/**`. Exercise library is read-only for clients. Validate fields and types in rules. Enable App Check.
- **Never commit secrets**: `google-services.json`, `GoogleService-Info.plist`, keystores, `.p8` keys, `.env`. They are git-ignored. CI gets them from GitHub Secrets.
- Provide privacy policy and terms links in settings and on the store listings.

## 8. Code conventions

- English only for code, comments, commits, and docs.
- Lints: `very_good_analysis`. Zero analyzer warnings. No `// ignore` without a one-line reason.
- Files < ~300 lines, widgets small and composed. Prefer `const` constructors.
- Naming: files `snake_case.dart`; types `UpperCamelCase`; members `lowerCamelCase`; providers end with `Provider`; repositories `XRepository` (interface) / `XRepositoryImpl`; screens end with `Screen`; Riverpod notifiers end with `Notifier`/`Controller`.
- Prefer immutable freezed models, sealed classes for states and errors. Use a typed `Failure` / `Result` pattern at the repository boundary, not raw exceptions in UI.
- Use `DateTime` in UTC for storage, local time only for display. Inject a `Clock` for testability.
- No business logic in widgets. No `BuildContext` across async gaps without `mounted` check.
- Comments explain *why*, not *what*. Public APIs get doc comments.
- Generated files (`*.g.dart`, `*.freezed.dart`, `app_localizations*.dart`) are never edited by hand. Regenerate with `dart run build_runner build --delete-conflicting-outputs`.

## 9. Testing

- Write tests **with** every feature, not after.
- Unit tests: domain, repositories, sync engine, unit conversion, PR detection, providers. Target **≥ 80% coverage** on `domain/` and `data/`.
- Widget tests for key screens (login, onboarding, settings, workout screen) including loading/error/empty states.
- Integration test for the main flow: guest start → log workout offline → create account → data kept.
- Mock Firebase with fakes (`fake_cloud_firestore`, `firebase_auth_mocks`) and an in-memory Drift DB. Tests must not hit the network.
- Firestore rules tested with the Firebase emulator. Cloud Functions tested with the emulator.
- Fix or delete flaky tests. Never disable a failing test to make CI green.

## 10. Git and CI/CD

- **Trunk-based**: `main` is always releasable. Short-lived branches: `feat/…`, `fix/…`, `chore/…`, `docs/…`. Merge via PR (squash).
- **Conventional Commits**: `feat(auth): add Apple sign-in`, `fix(sync): handle null updatedAt`. Subject ≤ 72 chars, imperative.
- Never commit directly to `main`, never force-push `main`, never skip hooks.
- PR requirements: `flutter analyze` clean, `dart format` clean, all tests pass, description of what/why, screenshots for UI changes.
- CI (GitHub Actions) on every PR: format check, analyze, tests with coverage, build check. On merge to `main`: build and deploy `staging`. On version tag `v*`: build and deploy `prod` (TestFlight + Play internal track).
- iOS builds run on a macOS runner (`macos-15-intel`, arm64 queue was saturated) with an App Store Connect API key, no Fastlane. Versioning via `pubspec.yaml` (`version: x.y.z+build`), build number from the CI run number.
- Three Firebase projects: `primallift-dev`, `primallift-staging`, `primallift-prod`. Selected by flavor. Never point dev builds at prod.

## 11. Rules for Claude

1. **Ask before** adding or upgrading any dependency, changing architecture, or changing the tech stack in section 2.
2. **Ask before** implementing anything not specified here, especially workout features (section 6).
3. Write or update tests with every change. Do not finish a task with failing tests.
4. Before declaring a task done, run: `dart format .`, `flutter analyze`, `flutter test`. Report real results, including failures.
5. Never edit generated files. Re-run codegen instead.
6. Never commit or expose secrets. Never put real API keys in code, tests, or docs.
7. Do not commit or push unless asked. Use Conventional Commits when asked.
8. Keep changes small and focused. No drive-by refactors.
9. Every user-facing string goes in the ARB files for both English and French.
10. Prefer the simplest solution that fits the architecture. Explain trade-offs briefly when there are several.
11. Do not invent brand assets, legal text, or medical/fitness claims. Flag them for the user.
12. When requirements are unclear, ask one concise question instead of guessing.

## 12. Setup checklist (foundation phase)

1. Create Flutter project `primallift` with bundle/app ID (to decide, e.g. `com.primallift.app`), set min iOS 15 / Android API 26, lock portrait.
2. Configure flavors (`dev`, `staging`, `prod`) for iOS and Android.
3. Create three Firebase projects, add apps, enable Auth (email, Google, Apple, Anonymous), Firestore, Storage, Crashlytics, Analytics, App Check; upgrade to Blaze for Cloud Functions.
4. Set up `very_good_analysis`, l10n (en, fr), theme, router, Riverpod bootstrap.
5. Build auth feature: guest start, email, Google, Apple, guest-to-account linking, sign out, delete account.
6. Build onboarding and settings (units, language, theme, privacy/consent, delete account, export data).
7. Set up GitHub Actions + Fastlane for TestFlight and Play internal.
