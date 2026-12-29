# Changelog

All notable progression entries for Comparex are documented here (most recent first).

---

## [6943603] - Phase 2 / Prompt 6: Create a user profile

- **Progression**: `2b23bc9` --> `6943603`
- **Commit Message**: `feat: add editable user profile with local persistence`

### Progression Summary
Added UserProfile model, SharedPreferences LocalStorage service, and reusable ProfileForm.
Profile screen now supports name, age, gender, occupation, annual income, state, and district.
Profile and theme preferences are saved on the device and restored on startup.

---

## [2b23bc9] - Phase 1 / Prompt 5: Add bottom navigation

- **Progression**: `3e7a224` --> `2b23bc9`
- **Commit Message**: `feat: add five-section bottom navigation with profile screen`

### Progression Summary
Configured bottom navigation with Home, Schemes, Compare, Saved, and Profile sections.
Replaced the template Guide tab with a Profile screen carrying theme selection and app ID details.
Aligned all section screens with the shared Material 3 style and updated navigation widget tests.

---

## [3e7a224] - Phase 1 / Prompt 4: Create the home screen

- **Progression**: `d552ea8` --> `3e7a224`
- **Commit Message**: `feat: build Comparex home screen with search, featured schemes and quick actions`

### Progression Summary
Added the home screen with greeting, search field, Compare Schemes hero card, and quick actions.
Introduced AppState/AppScope, Scheme model, reusable SchemeCard, and labelled sample featured schemes.
Added a widget test covering home content and navigation to main app sections.

---

## [d552ea8] - Phase 1 / Prompt 3: Create the welcome screen

- **Progression**: `b80e061` --> `d552ea8`
- **Commit Message**: `feat: add Comparex welcome screen with logo and comparison illustration`

### Progression Summary
Added a dark-green welcome screen with the Comparex logo, wordmark, description, and Get Started button.
Created a simple custom illustration of two scheme cards compared side by side.
Wired Get Started to open the main app shell and added widget tests for the entry flow.

---

## [b80e061] - Phase 1 / Prompt 2: Design the application theme

- **Progression**: `06b1cc3` --> `b80e061`
- **Commit Message**: `style: apply dark green and white accessible Material 3 theme`

### Progression Summary
Introduced AppColors with dark green primary, white cards, and light sage background.
Set readable 16px body text, generous line height, rounded 22px cards, and 54px buttons.
Kept high contrast in both light and dark modes with simple outline icons and large tap targets.

---

## [06b1cc3] - Phase 1 / Prompt 1: Create the mobile application

- **Progression**: `f136f6d` --> `06b1cc3`
- **Commit Message**: `feat: create Comparex app with ID 25BIT106 and Android emulator setup`

### Progression Summary
Renamed the Flutter project to Comparex with a clean screen, theme, and config structure.
Set the Android application ID to com.comparex.app25BIT106 (embedding 25BIT106 in a valid package name) and added AppConfig.appId.
Verified the app launches on the Android emulator emulator-5554 and saved screenshot 01-app-shell.png.

---

## [f136f6d] - Comparex implementation plan

- **Progression**: `262e79b` --> `f136f6d`
- **Commit Message**: `docs: add Comparex implementation plan`

### Progression Summary
Replaced the template plan with the Comparex government-scheme comparison plan.
Defined five screens, offline data models, indicative scheme catalogue, and milestone scope.
Documented verification steps, screenshot mapping, and official-portal disclaimer.

---
