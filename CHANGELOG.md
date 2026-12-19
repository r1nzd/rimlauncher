# Changelog

All notable changes to this project are documented in this file.

## [Unreleased] - v0.1-beta

### Added

- Flutter project with application ID com.acee.mlauncher, minSdk 26, targetSdk 36 and arm64-v8a only.
- Rust crate mlauncher_core built as a cdylib, with a version function exposed over FFI.
- Dart FFI bridge that loads libmlauncher_core.so.
- Launcher intents HOME and DEFAULT, plus overlay, package query, vibrate and battery optimization permissions.
- Permissions bridge between Kotlin and Dart.
- Onboarding screen with Overlay, Accessibility and Autostart and battery steps.
- Comment scanning script and GitHub Actions workflow.
- GPLv3 license, README, CONTRIBUTING and SECURITY documents.

### Known limitations

- The accessibility service is not implemented yet, so the Accessibility onboarding step cannot be granted until v0.2-beta.
