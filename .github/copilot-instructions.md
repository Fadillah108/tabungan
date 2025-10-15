# Copilot instructions for this repo

This repo is a Flutter app for a savings/coop product (tabungan). Use these guardrails to be productive fast.

## Architecture and flows
- Entry: `lib/main.dart`. It initializes locale (id_ID) and decides the initial screen based on `EventPref.getUser()`.
  - When loading: show a spinner.
  - If no user: go to `LauncherPage` (`lib/launcer.dart`) -> then `IntroScreen` (`lib/introduction.dart`).
  - If user exists: go to `LauncherPage2` (`lib/launcer2.dart`) -> then `Login2` (`lib/login2.dart`).
- UI pages/components live under `lib/` with folders:
  - `config/` (constants like colors and assets), `controller/`, `daftar/` (registration), `event/` (prefs/helpers), `model/` (data models), `page/`, `widget/`.
- Assets are under `assets/` and loaded via `pubspec.yaml` (the whole `assets/` folder is included). Fonts include `Nunito.ttf`; Google Fonts is used selectively via `google_fonts`.

## Key files
- `lib/main.dart` – app bootstrap, routing decision by role via shared prefs (`EventPref`).
- `lib/launcer.dart` and `lib/launcer2.dart` – splash screens. Current design:
  - White background, orange top circles, large orange curved bottom, centered logo `assets/New logo gusti artha sejahtera hijau 2.png`, caption "© PT. Gusti Global Group" in Roboto Semi Bold.
  - Splash delay: 4s using `Timer(Duration(seconds: 4))`.
- `lib/login.dart`, `lib/login2.dart` – login UIs (second used after `LauncherPage2`).
- `lib/introduction.dart` – intro screens presented after first launcher.
- `lib/event/event_pref.dart` – shared preferences utilities for user persistence.
- `lib/model/user.dart` – user model; roles: `siswa`, `guru`, used to branch initial route.

## Conventions
- Navigation uses `Navigator.of(context).pushReplacement` for splash -> next page.
- Theming uses `Asset.colorPrimary` (in `lib/config/asset.dart`) and white scaffold backgrounds.
- Image assets are referenced with `Image.asset('assets/…')`. Keep filenames exact (spaces exist in some filenames).
- Date/locale: initializes `intl` locale `id_ID` at startup.

## Build and run
- Ensure Flutter/Dart installed and device available.
- Get deps:
  - run: `flutter pub get`
- Run app (Windows desktop as example):
  - run: `flutter run -d windows`
- Platforms supported (folders exist): Android, iOS, Web, Windows, macOS, Linux. Desktop requires enabling in Flutter config if not already.

## Testing
- Minimal tests under `test/` (default widget test). Use:
  - run: `flutter test`

## Adding assets
- Place files in `assets/` and ensure the folder is included (already configured). No need to list each file.

## Patterns worth following
- For splash/intro changes, touch only `launcer.dart` / `launcer2.dart` and associated target pages; keep the timing logic via `Timer`.
- When editing UI, prefer `Stack`+`Positioned` for decorative shapes as used in splash.
- When using fonts: prefer `GoogleFonts.roboto` for Roboto weights; use `fontWeight: FontWeight.w600` for Semi Bold.

## Gotchas
- Some asset filenames contain spaces; reference them verbatim (e.g., `assets/New logo gusti artha sejahtera hijau 2.png`).
- `EventPref.getUser()` is async; guard `!mounted` before setState (already implemented in `main.dart`).
- If adding new packages, update `pubspec.yaml` and run `flutter pub get`.

## Quick examples
- Load an image asset:
  - `Image.asset('assets/logo.png', width: 120)`
- Use Roboto Semi Bold:
  - `GoogleFonts.roboto(fontWeight: FontWeight.w600, fontSize: 16)`
- Navigate from splash after delay:
  - `Timer(Duration(seconds: 4), () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => NextPage())))`
