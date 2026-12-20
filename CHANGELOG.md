# Changelog

All notable changes to this project are documented in this file.

## [Unreleased] - v0.3-beta

### Added

- Rust gesture resolver reports swipe progress and a one-time threshold flag.
- Haptic feedback at the swipe threshold instead of on release.
- EdgeIndicatorView drawing a pill that grows with swipe progress, using Dynamic Color on Android 12 and later.

## v0.2-beta

### Added

- LauncherAccessibilityService performing global Back, Home and Recents actions.
- GestureOverlayService with three thin touch regions on the left, right and bottom edges.
- Rust gesture resolver reached through JNI: horizontal swipes from the side edges send Back, an upward swipe from the bottom sends Home, and an upward swipe held for 300 ms sends Recents.
- Haptic feedback when a gesture is recognized.
- The overlay starts automatically when the overlay permission is granted.

## [Unreleased] - v0.1-beta

### Added

- Flutter project with application ID com.acee.rimlauncher, minSdk 26, targetSdk 36 and arm64-v8a only.
- Rust crate rimlauncher_core built as a cdylib, with a version function exposed over FFI.
- Dart FFI bridge that loads librimlauncher_core.so.
- Launcher intents HOME and DEFAULT, plus overlay, package query, vibrate and battery optimization permissions.
- Permissions bridge between Kotlin and Dart.
- Onboarding screen with Overlay, Accessibility and Autostart and battery steps.
- GitHub Actions workflow.
- GPLv3 license, README, CONTRIBUTING and SECURITY documents.
