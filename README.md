# Mindless

**Reclaim your focus. Move your body. Understand your wellbeing.**

A calm, glassmorphic Flutter app that combines a focus/Pomodoro timer, digital-wellbeing controls, a health dashboard, and guided exercise tracking in one place.

![Flutter](https://img.shields.io/badge/Flutter-3.47.9-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13.7-0175C2?logo=dart&logoColor=white)
![Version](https://img.shields.io/badge/version-1.0.0%2B1-E07A45)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-E07A45)

---

## Overview

Modern routines pull attention in two opposite directions: screens keep us seated and scrolling, while movement gets pushed to "later." **Mindless** is built around the simple idea that focus and physical health are the same habit loop — when you spend less time passively consuming, you have more room to move, and when you move, you focus better.

The app gives you:

- A **focus timer** with session tracking and in-app digital-wellbeing controls.
- A **health dashboard** with activity rings, vitals, and a detailed metric browser.
- An **exercise hub** with six activities, artwork-led cards, and a live workout HUD.
- A **personal space** for achievements, records, settings, and light/dark theming.

Everything is wrapped in a custom liquid-glass design system (frosted blur, specular highlights, ambient brand glows, and 3D press/tilt surfaces) built on Flutter's own rendering primitives — no UI kit, no backend, no account.

> **Current scope:** this is a fully working front-end prototype. All metrics, workouts, streaks, and history are held **in memory** and reset when the app restarts. No device sensors, OS usage-stat APIs, HealthKit/Health Connect, or notifications are wired up yet. See [Current Scope & Limitations](#current-scope--limitations).

---

## Key Features

### 🧘 Focus & Digital Wellbeing
- **Pomodoro-style timer** with three modes: **Focus (25:00)**, **Short Break (5:00)**, and **Long Break (15:00)**.
- Animated **countdown dial** with a 60-tick bezel, sweep-gradient progress arc, and a moving knob.
- **START / PAUSE** controls with an animated 3D press state.
- **Four session hearts** that fill as sessions complete.
- **Digital Wellbeing controls** for *Do Not Disturb* and *App blocking* (in-app toggles).
- Animated **3D heart mascot** that breathes/floats while the timer screen is open.

### ❤️ Health Dashboard
- Animated **three-ring activity summary** (Move / Exercise / Stand) with a heart-rate (BPM) readout in the center.
- Glass **vital cards** for Heart rate, Steps, Sleep, and Calories.
- **Health Data** screen with 11 metric groups:
  `Profile`, `Steps`, `Distance`, `Calories`, `Sleep`, `Menstrual period`, `Exercise`, `Heart health`, `Stress`, `Oxygen saturation`, `Weight`.
- Each metric opens a **glass bottom sheet** with detailed values and a DONE action.
- 3D tilt interaction on the hero card.

### 🏃 Exercise
- Six activities, each with custom artwork from `assets/images/`:
  `Outdoor run`, `Indoor run`, `Outdoor walk`, `Outdoor cycle`, `Indoor cycle`, `Pool swim`.
- Responsive **2-column glass grid** with image vignettes, accent bars, and 3D touch tilt.
- Horizontal **activity switcher** synced with the grid selection.
- **Daily summary card**: Minutes, Steps, Distance, Calories.
- **Hero launch screen**: full-bleed artwork, frosted control dock, workout settings action, `+ Set goal`, and a glowing **GO** button with pulsing radar rings.
- **Live workout HUD**: large elapsed timer plus frosted metric pills for **Distance, Pace, and Calories**, a pause/play control, and a **slide-to-finish** gesture.
- Finishing a workout updates the in-memory summary using per-activity speed and calorie heuristics, then confirms with a snackbar.

### 👤 Me
- Glass **profile header** with a 7-day streak indicator.
- **Four 3D medallions** (7-Day Streak, Focus Master, Early Bird, Step Star) that can be dragged to rotate in 3D.
- **Records** shortcuts for Health data and Exercise record.
- **Settings** toggles for App Lock, Daily Limits, and Bedtime Reminder.
- **Theme switch** with an animated sun/moon pill (light mode is the default).
- App version label.

### ✨ UI / Design System
- **Liquid glass** surfaces: multi-stop translucent gradients, top specular rims, edge highlights, and soft brand-tinted depth.
- **Selective real blur** (`BackdropFilter`) reserved for floating overlays — bottom navigation, hero dock, HUD pills — so scrolling lists stay fast.
- **Burnt-orange brand** (`#E07A45`) with warm highlights (`#F09A6A`) across rings, dials, switches, sliders, and CTAs.
- **3D interaction primitives**: press-depth buttons, tilt cards, gradient medallions, and ambient radial glows.
- **Animated light/dark theme transition** with a full `ThemeExtension` token set.
- Light and dark palettes with warm, low-contrast surfaces.

### 🚀 Onboarding
- Three-page intro carousel with Skip/Next controls.
- Permissions step with health, notification, and screen-time switches.
- "No account required. Data stays on your device." messaging.

---

## Screenshots / Demo

> Placeholder grid — drop real captures into `assets/screenshots/` using the file names below. This folder is documentation-only and is not bundled into the app.

| Focus | Health |
| :---: | :---: |
| ![Focus screen](assets/screenshots/focus.png) | ![Health screen](assets/screenshots/health.png) |

| Exercise | Me |
| :---: | :---: |
| ![Exercise screen](assets/screenshots/exercise.png) | ![Me screen](assets/screenshots/me.png) |

| Onboarding | Live Workout HUD |
| :---: | :---: |
| ![Onboarding](assets/screenshots/onboarding.png) | ![Live workout HUD](assets/screenshots/exercise-live.png) |

Expected files: `focus.png`, `health.png`, `exercise.png`, `me.png`, `onboarding.png`, `exercise-live.png`.

---

## Tech Stack & Dependencies

**Framework:** Flutter `3.47.9` (stable) · **Language:** Dart `3.13.7` (`sdk: ^3.13.7`) · **App version:** `1.0.0+1`

### Runtime dependencies

| Package | Version | Role in this project |
| --- | --- | --- |
| `flutter` | SDK | UI framework, animation, painting, and platform channels. |
| `cupertino_icons` | `^1.0.8` | iOS-style icon glyphs (part of the default Flutter template; the UI uses Material icons). |
| `google_fonts` | `^6.2.1` | **Playfair Display** for serif headings and **Outfit** for body/UI text. Fonts are fetched and cached at runtime. |

### Development dependencies

| Package | Version | Role |
| --- | --- | --- |
| `flutter_test` | SDK | Widget testing (`test/widget_test.dart` smoke test). |
| `flutter_lints` | `^6.0.0` | Recommended lint set via `analysis_options.yaml`. |

### What is *not* used (by design)

There is **no** state-management package (Bloc/Riverpod/Provider), routing package (go_router), local database (Hive/sqflite/shared_preferences), chart library, notification plugin, health plugin, or HTTP client. Everything is built with Flutter SDK primitives:

- `StatefulWidget` + `setState` for screen-local state
- `ValueNotifier` + `ValueListenableBuilder` for timers and counters
- `ChangeNotifier` + `InheritedNotifier` (`ThemeScope`) for theme state
- `AnimationController` / `TweenAnimationBuilder` for motion
- `CustomPainter` for dials, rings, and radar effects
- `Image.asset` for exercise artwork

---

## Project Architecture & Folder Structure

```
mind_less/
├── android/                        # Android host project (Kotlin, Gradle, Java 17)
├── ios/                            # iOS host project (Swift, Xcode)
├── web/                            # Web host shell
├── windows/ macos/ linux/          # Desktop host shells
├── assets/
│   └── images/                     # 6 exercise PNGs (registered in pubspec.yaml)
├── lib/
│   ├── main.dart                   # App bootstrap, ThemeScope, onboarding gate
│   ├── screens/
│   │   ├── home_shell.dart         # 4-tab shell, ambient glows, floating glass nav
│   │   ├── onboarding_screen.dart  # Intro carousel + permissions step
│   │   ├── focus_screen.dart       # Timer, dial painter, session hearts, DND toggles
│   │   ├── health_screen.dart      # Rings, vital cards, health data list + sheets
│   │   ├── exercise_screen.dart    # Activity grid, hero launch, live HUD, finish slider
│   │   └── me_screen.dart          # Profile, medallions, records, settings, theme
│   ├── theme/
│   │   ├── app_theme.dart          # AppColors, AppTokens (ThemeExtension), ThemeData
│   │   └── theme_controller.dart   # ThemeController + ThemeScope (InheritedNotifier)
│   └── widgets/
│       ├── heart_mascot.dart       # 3D heart mascot + session-heart painters
│       └── three_d_widgets.dart    # Glass + 3D reusable primitives
├── test/
│   └── widget_test.dart            # App boot smoke test
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

### Layer responsibilities

| Layer | Files | Responsibility |
| --- | --- | --- |
| **Bootstrap** | `main.dart` | Initializes the binding, transparent system bars, `ThemeScope`, `MaterialApp`, animated theme switching, and the in-memory onboarding gate. |
| **Navigation shell** | `screens/home_shell.dart` | `IndexedStack` over the four tabs, ambient brand glows, and the floating frosted-glass bottom bar. |
| **Screens** | `screens/*.dart` | Self-contained feature screens. Each owns its demo data and ephemeral state. |
| **Theme** | `theme/*` | Brand palette, glass tokens, light/dark `ThemeData`, typography, and theme change notification. |
| **Design primitives** | `widgets/three_d_widgets.dart` | `GlassContainer` (gradient glass), `GlassBlurSurface` (blurred glass), `Press3D`, `Tilt3DCard`, `BeveledSurface`, `Raised3DButton`, `IconBadge3D`, `AmbientGlow`. |
| **Custom graphics** | `widgets/heart_mascot.dart` | Hand-painted 3D heart mascot and session-heart dots. |

### State flow

```
main.dart
  └── ThemeController (ChangeNotifier)
        └── ThemeScope (InheritedNotifier)
              └── MaterialApp (themeMode from controller)
                    ├── OnboardingScreen → in-memory _onboarded flag
                    └── HomeShell → IndexedStack
                          ├── FocusScreen    (setState + ValueNotifier + Timer)
                          ├── HealthScreen   (setState + AnimationController)
                          ├── ExerciseScreen (setState + ValueNotifier + Timer)
                          └── MeScreen       (setState + ThemeScope)
```

There is no repository/service layer yet; demo values live inside each screen. This keeps the prototype readable but is the first thing to refactor for persistence (see Roadmap).

### Rendering & performance approach

- **Blur is opt-in, not global:** `BackdropFilter` is limited to floating overlays (bottom nav, hero dock, HUD pills). Scrollable lists and cards use cheap gradient-based `GlassContainer`.
- **`RepaintBoundary`** wraps continuous animations (mascot, timer dial, activity rings, radar pulse).
- Motion uses **transforms and gradients** rather than animated opacity or `saveLayer` loops.
- Timer ticks are isolated with `ValueNotifier`, so only the affected readouts rebuild.
- Custom painters implement `shouldRepaint` with value comparisons.

---

## Getting Started

### Prerequisites

- **Flutter 3.47.x** (stable channel) with **Dart 3.13.7**
- **Android Studio** (Android SDK + emulator) and/or **Xcode** (iOS simulator, macOS only)
- A connected device or running emulator/simulator
- For Android builds: Java 17 (the Gradle config targets JVM 17)

Check your toolchain:

```bash
flutter --version
flutter doctor
```

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/singhkrishna172/mind_less.git
cd mind_less

# 2. Install dependencies
flutter pub get

# 3. Run on the default/attached device
flutter run

# Optional: target a specific device
flutter devices
flutter run -d <device-id>
```

### Build

```bash
flutter build apk --debug      # Android debug APK
flutter build apk --release    # Android release APK
flutter build ios              # iOS (requires macOS + signing)
flutter build web              # Web bundle
flutter build windows          # Windows desktop
```

### Tests & static analysis

```bash
flutter analyze   # expected: No issues found!
flutter test      # runs the widget smoke test
dart format .     # formatting
```

### Android / iOS configuration

**No runtime permissions are declared or requested by the current code.**

- `android/app/src/main/AndroidManifest.xml` contains only the launcher activity, the standard Flutter embedding metadata, and the `ACTION_PROCESS_TEXT` query. There are **no** `PACKAGE_USAGE_STATS`, notification, location, activity-recognition, or health permissions.
- `ios/Runner/Info.plist` contains **no** HealthKit, notification, motion, or location usage descriptions.
- The onboarding permission switches (`Health data`, `Notifications`, `Screen time access`) and the **DND / App blocking** toggles are **in-app UI state only** — they do not trigger OS permission dialogs or enable system features.

This is intentional for the front-end prototype. When integrating real capabilities, add only what you actually use:

| Capability | Android | iOS |
| --- | --- | --- |
| Screen-time / usage stats | `PACKAGE_USAGE_STATS` special access + `UsageStatsManager` | Family Controls / DeviceActivity entitlements |
| Step & workout sensors | `ACTIVITY_RECOGNITION`, `FOREGROUND_SERVICE` (if applicable) | `NSMotionUsageDescription`, HealthKit entitlements |
| Health data | Health Connect permissions | HealthKit usage descriptions + entitlements |
| Reminders | `POST_NOTIFICATIONS` (Android 13+) | `UNUserNotificationCenter` authorization |
| Location-based tracking | `ACCESS_FINE_LOCATION` | `NSLocationWhenInUseUsageDescription` |

### Production checklist

Before publishing, address the template defaults:

- Change `applicationId` from `com.example.mind_less` and the iOS bundle identifier.
- Replace the debug signing config in `android/app/build.gradle.kts` with a release keystore.
- Align display names (`mind_less` on Android, `Mind Less` on iOS).
- Bundle fonts locally if the app must work fully offline (`google_fonts` downloads on first use).
- Add your own launcher icons and splash branding.

---

## Current Scope & Limitations

| Area | What exists today | Not implemented yet |
| --- | --- | --- |
| Focus timer | Real countdown, pause/resume, mode switching, session-heart counter | Persisted sessions, background timer, notifications |
| Screen-time analytics | Digital-wellbeing toggle UI | Actual usage tracking or app blocking |
| Health | Animated rings, vitals, 11 metric detail sheets | Device/HealthKit/Health Connect data; all values are demo data |
| Exercise | 6 activities, live timer, computed distance/pace/calories, finish flow, in-memory summary | GPS/sensors, map, route history, persisted workouts |
| Streaks & achievements | Displayed badges and a 7-day streak label | Computed streaks or unlock logic |
| Notifications / bedtime | Settings toggles (UI state) | Scheduled reminders, OS permission flow |
| Personalization | Light/dark theme (light default), animated transition | Theme persistence and additional themes |
| Data storage | In-memory only | Local database / preferences |
| Onboarding | 3 intro pages + permissions step | Persistence; it appears on every launch |

---

## Roadmap

- [ ] Persist onboarding state and theme choice (`shared_preferences` or similar).
- [ ] Add local persistence for focus sessions, workouts, and streaks.
- [ ] Integrate real screen-time data (Android `UsageStatsManager`, iOS DeviceActivity) with a permission flow.
- [ ] Integrate Health Connect / HealthKit for steps, heart rate, sleep, and workouts.
- [ ] Add notification scheduling for focus starts, breaks, and bedtime.
- [ ] Add GPS/route tracking and real sensor-based workout metrics.
- [ ] Replace demo data with models + repositories (introduce a service layer).
- [ ] Add configurable goals (steps, distance, calories, focus duration).
- [ ] Add app lock via biometrics/device authentication.
- [ ] Expand test coverage (widget tests per screen, golden tests) and add CI (`analyze` + `test`).
- [ ] Add release signing, launcher icons, splash screens, and store metadata.
- [ ] Bundle fonts and optimize exercise artwork for faster startup.

---

## Contributing

Contributions are welcome.

1. Fork the repository and create a feature branch:
   ```bash
   git checkout -b feat/your-feature
   ```
2. Follow the existing structure and visual language:
   - Reuse `GlassContainer` / `GlassBlurSurface` and the 3D primitives in `lib/widgets/three_d_widgets.dart`.
   - Use `AppTokens.of(context)` for colors instead of hard-coded values.
   - Keep `BackdropFilter` out of scrolling lists.
   - Wrap continuous animations in `RepaintBoundary`.
3. Verify before opening a pull request:
   ```bash
   dart format .
   flutter analyze
   flutter test
   ```
4. Commit with a clear message and open a pull request describing the change and any screenshots.

Bug reports and design suggestions are welcome via [GitHub Issues](https://github.com/singhkrishna172/mind_less/issues).

---

## License

Released under the **MIT License**.

> **Note:** the repository does not currently include a `LICENSE` file. Add the standard MIT license text (with your name and year) before distributing or publishing the project.

---

<p align="center">Built with Flutter · Focus more, move more, mind less.</p>
