# Recovery Tracker

[![ci](https://github.com/ebeyrer/recovery-tracker/actions/workflows/ci.yml/badge.svg)](https://github.com/ebeyrer/recovery-tracker/actions/workflows/ci.yml)

An iOS app for people who recover from an injury. It logs pain, symptoms, sleep, mood and activity twice a day, and exports a PDF report for doctors and physical therapists.

Memory is a bad record between appointments. This app replaces "I think it was worse last week" with timestamped data that a provider can trust.

## Features

- **Twice-daily check-ins.** AM and PM check-ins take about 30 seconds each. Local notifications remind you at the times you choose.
- **Quick logs at any time.** Log pain (location and severity), symptoms, or an activity from the Today screen.
- **Trends.** Charts for pain over time, a symptom heatmap, sleep and mood, and triggers.
- **Weekly insights, written on the device.** A weekly view compares this week with last week (pain, sleep, mood, check-in consistency), plots pain against sleep, measures how strongly sleep and pain move together, and ranks which activities go with better or worse days. A plain-language summary is written from templates on the device. No entry is sent to an AI service.
- **PDF export.** Select a date range and the sections, then share the report from the iOS share sheet.
- **A record that cannot be changed silently.** Entries are never edited. A correction is a new entry, so the timeline keeps its full history. The only way to remove entries is "Delete all my data", which erases everything you have stored.

## How it works

| Layer | Choice |
|---|---|
| UI and state | Flutter, `flutter_bloc` (one bloc or cubit per feature) |
| Models | `freezed` + `json_serializable` |
| Dependency injection | `get_it` |
| Backend | Firebase Auth (Sign in with Apple) and Cloud Firestore |
| Charts and PDF | `fl_chart`, `pdf`, `printing` |
| Notifications | `flutter_local_notifications` + `timezone` |

The code is organized by feature (`lib/features/<feature>`), with repositories in `lib/repositories` and shared code in `lib/core`. Repositories return a `Result` type (`Ok` or `Err`), so the UI handles each failure explicitly instead of catching exceptions.

**No-edit history is enforced on the server, not only in the app.** The Firestore security rules allow a user to create entries in their own collections and reject every update. Only the owner can delete their entries, which is what "Delete all my data" does. Nobody else can:

```
allow create: if isOwner(uid) && validPain(request.resource.data);
allow update: if false;
allow delete: if isOwner(uid);
```

The rules also validate the shape of each entry, so a modified client cannot write bad data.

### How the insights are computed

`lib/features/insights/weekly_insights.dart` is pure Dart with no Flutter or Firebase imports, so it is easy to test.

- **Week over week.** Daily averages for the last 7 days are compared with the 7 days before.
- **Sleep and pain.** A Pearson correlation between hours slept and pain on the same day, over 28 days. It needs at least 5 paired days before it appears in the summary.
- **Activities.** Pain on days with an activity is compared with pain on days without it. First, each day's pain is measured against a linear recovery trend. Without this step, an activity that you logged mostly early in recovery would look like a trigger only because pain was higher then.
- **Summary.** Sentences are written from templates, and the wording is cautious on purpose ("looks like", "seems to help"). These are patterns in self-reported data, not medical advice.

## Tests

- **90 Dart tests** for models, repositories, blocs and widgets. They use `bloc_test`, `mocktail`, `fake_cloud_firestore` and `firebase_auth_mocks`.
- **Security rules tests** run against the Firestore emulator with `@firebase/rules-unit-testing`. They prove that a user cannot read another user's profile, that nobody can edit or overwrite an entry, that only the owner can delete their own entries, and that invalid values (for example a pain score above 10) are rejected.
- **Screenshots.** `test/screenshots` renders the real app shell with mocked repositories and about 5 weeks of seeded demo data. It is skipped unless you pass an output folder:
  `flutter test test/screenshots --dart-define=SCREENSHOT_DIR=$PWD/shots --dart-define=SCREENSHOT_VIEWS=Today,Trends,Insights,Export`
- **CI** runs `flutter analyze`, `flutter test --coverage` and the rules tests on every push.

## Run it

Requirements: Flutter 3.50 (stable), Xcode 27 or newer, iOS 15 or newer, and a Firebase project with Apple sign-in enabled.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

Run the tests:

```bash
flutter test
cd test_security_rules && npm ci && npm test
```

## Status

Version 1 is feature-complete for personal use on iOS. Possible next steps: HealthKit import, and a Lock Screen widget for faster check-ins.
