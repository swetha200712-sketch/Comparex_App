# RainWater Calculator Implementation Plan

## Goal

Build an offline-first Flutter mobile application that helps homeowners and water-conscious users estimate rainwater collection potential from rainfall, catchment area, runoff coefficient, and collection efficiency.

When opened, the app should present a polished Material 3 dashboard with quick calculation actions, bottom navigation, recent records, and clear light/dark themes.

## Screens

- **Dashboard**: monthly/annual summary, latest estimate, and quick-start action.
- **Calculator**: rainfall, roof area, runoff coefficient, and efficiency inputs with a calculated result.
- **History**: saved calculations with date, source, volume, and delete support.
- **Guide**: practical rainwater harvesting tips and a runoff-coefficient reference.
- **Settings**: theme selection, units preference, reset data, and app information.

## Bottom Navigation

- Home
- Calculate
- History
- Guide

## Data Model and Offline Persistence

- `RainCalculation` stores id, name, rainfall mm, catchment area m2, runoff coefficient, efficiency percent, calculated liters, and createdAt.
- `AppPreferences` stores theme mode and display-unit preferences.
- Persist local records and preferences in SharedPreferences using JSON encoding; no login or network dependency is required.

## Theme and Folder Structure

- Material 3 with light and dark themes, consistent seed color, typography, cards, and accessible contrast.
- `lib/main.dart`: app startup and theme binding.
- `lib/app.dart`: root MaterialApp and navigation shell.
- `lib/models/`: calculation and preference data models.
- `lib/services/`: local persistence services.
- `lib/providers/`: app state and change-notification controllers.
- `lib/screens/`: dashboard, calculator, history, guide, and settings screens.
- `lib/widgets/`: reusable cards, input fields, result panels, and navigation components.
- `lib/theme/`: light/dark ThemeData and color definitions.
- `lib/utils/`: formatting and rainwater calculation helpers.

## Milestones

| Milestone | Deliverable |
|---|---|
| M1 | Flutter project, app shell, bottom navigation, and complete light/dark theme foundation. |
| M2 | Rainwater calculation engine and calculator screen with validation and formatted liters/m3 result. |
| M3 | Offline SharedPreferences storage, calculation model, save/delete actions, and history screen. |
| M4 | Dashboard summaries, latest calculation card, quick action, and useful empty state. |
| M5 | Guide screen with harvesting tips and runoff-coefficient reference. |
| M6 | Settings, theme switching, units preference, data reset, polish, and release verification. |

## Screenshots

- M1 -> `assets/screenshots/01-app-shell.png`
- M2 -> `assets/screenshots/02-calculator.png`
- M3 -> `assets/screenshots/03-history.png`
- M4 -> `assets/screenshots/04-dashboard.png`
- M5 -> `assets/screenshots/05-guide.png`
- M6 -> `assets/screenshots/06-settings.png`

## Verification

- Run `flutter analyze` and `flutter test` after every milestone.
- Add focused tests for volume calculation, unit formatting, persistence, and navigation behavior.
- At the end, run `flutter build apk --release` and `flutter build appbundle --release`.

## Risks and Open Questions

- Flutter and adb are not currently available on PATH, so project creation and execution may require SDK installation.
- Chrome/Web can validate UI before Android, but final APK/AAB generation needs the Flutter Android toolchain.
- Runoff coefficient and collection efficiency are estimates; the UI will clearly label values as planning estimates.
