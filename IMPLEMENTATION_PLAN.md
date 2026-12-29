# Comparex Implementation Plan

## Goal

Build an offline-first Flutter mobile application, **Comparex**, that helps citizens compare Indian government services and welfare schemes. Users enter a few relevant details (category, age, household income, family size, state, occupation, and flags such as student/woman/farmer), then examine ranked eligibility and side-by-side scheme comparisons with benefits, required documents, and concrete next-step guidance so they can make a better-informed choice.

When opened, the app shows a Material 3 dashboard with a quick-start comparison action, popular scheme categories, saved comparisons, and a clear reminder that all information is indicative and must be verified on official portals.

## Screens

- **Home (Dashboard)**: summary of matched schemes, quick-start "Compare schemes" action, category shortcuts, saved comparison count, and official-verification notice.
- **Compare**: citizen profile input form, ranked eligible/partial matches, and a side-by-side comparison matrix for up to 3 chosen schemes with benefits, documents, and next steps.
- **Schemes**: searchable/filterable catalogue of curated schemes with a detail sheet (eligibility, benefits, documents, steps, official portal name).
- **Saved**: saved comparisons and bookmarked schemes with open/delete actions.
- **Guide**: how comparison scoring works, common document checklist, and verification/disclaimer guidance; includes theme mode control.

## Bottom Navigation

Home · Compare · Schemes · Saved · Guide

## Data Model and Offline Persistence

- `CitizenProfile`: category, age, annual household income (INR), family size, state, occupation, landholding acres, and boolean flags (`isStudent`, `isWoman`, `hasDisability`, `isArtisan`, `isStreetVendor`).
- `Scheme`: id, name, shortName, ministry, domain (Agriculture, Health, Housing, Education, Finance, Social Security, Livelihood), summary, benefitHeadline, indicativeBenefitValue, eligibility criteria (`SchemeCriteria`), requiredDocuments, applicationSteps, portalName, and tags.
- `EligibilityResult`: scheme, status (`eligible`, `partial`, `notEligible`), matchPercent, matchedReasons, missingReasons, estimatedBenefit, and nextStep.
- `SavedComparison`: id, profile snapshot, selected scheme ids, createdAt, label.
- `AppPreferences`: theme mode (`system`, `light`, `dark`).
- Persist profiles, saved comparisons, bookmarks, and preferences in `SharedPreferences` using JSON encoding; no login or network dependency.

## Theme and Folder Structure

- Material 3 with a civic blue/teal seed, light + dark themes, clear status chips, and accessible contrast.
- `lib/main.dart`: startup, preference loading, and theme binding.
- `lib/app.dart`: root MaterialApp and 5-tab navigation shell.
- `lib/models/`: `citizen_profile.dart`, `scheme.dart`, `eligibility_result.dart`, `saved_comparison.dart`.
- `lib/data/`: curated offline `schemes_catalog.dart` with indicative central-scheme information.
- `lib/services/`: `eligibility_engine.dart`, `local_storage.dart`.
- `lib/providers/`: `app_state.dart` (ChangeNotifier for profile, selection, bookmarks, saved comparisons, theme).
- `lib/screens/`: `home_screen.dart`, `compare_screen.dart`, `schemes_screen.dart`, `saved_screen.dart`, `guide_screen.dart`.
- `lib/widgets/`: `app_card.dart`, `status_badge.dart`, `profile_form.dart`, `comparison_table.dart`, `scheme_card.dart`, `empty_state.dart`.
- `lib/theme/app_theme.dart`: light/dark ThemeData and semantic colors.
- `lib/utils/formatters.dart`: INR, percent, and date formatting helpers.

## Milestones

| Milestone | Deliverable |
|---|---|
| M1 | Rename Flutter project to `comparex`, app shell with 5-tab navigation, Material 3 light/dark theme, baseline widget test. |
| M2 | Domain models, curated offline scheme catalogue, and pure eligibility/scoring/comparison engine with unit tests. |
| M3 | SharedPreferences persistence + AppState provider (profile, bookmarks, saved comparisons, theme), with storage tests. |
| M4 | Compare screen: profile form, ranked eligibility results, and side-by-side comparison of up to 3 schemes. |
| M5 | Home dashboard, searchable Schemes catalogue with detail view, Saved screen, and Guide/disclaimer screen. |
| M6 | Theme switching, UX polish, empty/error states, full analyze/test verification, and release build artifacts. |

## Screenshots

- M1 -> `assets/screenshots/01-app-shell.png`
- M2 -> `assets/screenshots/02-eligibility-results.png`
- M3 -> `assets/screenshots/03-saved-comparisons.png`
- M4 -> `assets/screenshots/04-compare.png`
- M5 -> `assets/screenshots/05-schemes-catalogue.png`
- M6 -> `assets/screenshots/06-guide-settings.png`

Screenshots are captured from a real running Chrome build only. If capture fails, the checkpoint reports "screenshot not captured" and no image is fabricated or reused.

## Verification

- Run `flutter analyze` (0 issues) and `flutter test` (all passing) at every milestone.
- Unit tests cover eligibility scoring, benefit estimation, comparison ranking, formatting, and persistence round-trips.
- Widget tests cover navigation and core compare flow.
- At the end, run `flutter build apk --release` and `flutter build appbundle --release` when the Android SDK toolchain is available.

## Risks and Open Questions

- Scheme eligibility rules, benefit amounts, and interest rates change over time; all figures are labelled indicative and the UI directs users to official portals for confirmation.
- The offline catalogue covers common central government schemes; state-specific schemes are not exhaustively listed and can be added later.
- Flutter is installed at `C:\src\flutter` (not on PATH) and is used explicitly for all commands.
- APK/AAB builds require an Android SDK installation; if unavailable, report plainly without inventing artifacts.
