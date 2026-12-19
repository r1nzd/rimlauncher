# rimlauncher

An open-source Android launcher with a system-wide edge gesture layer, built with Flutter, Rust and a thin Kotlin shell.

Status: beta. Every version below v1.0.0 is a pre-release.

## Warning

rimlauncher is unstable beta software. It uses an overlay and an accessibility service that can interfere with system navigation, and it may crash or behave unexpectedly. Use it at your own risk. The authors give no warranty and accept no responsibility for any damage, data loss or other problems caused by its use.

## Architecture

- Flutter and Dart: home screen, app drawer, onboarding, settings, state.
- Rust (rimlauncher_core): gesture state machine, app index, icon cache, configuration schema.
- Kotlin: only the Android SDK APIs that cannot be reached otherwise.

## Build

Requirements: Flutter stable, Rust with the aarch64-linux-android target, cargo-ndk, Android SDK 36 and NDK 27.

Build the Rust core with cargo ndk -t arm64-v8a -o android/app/src/main/jniLibs build --release inside the rust directory, then run flutter build apk from the repository root.

## License

GPLv3. See LICENSE. Google Sans Flex and Material Symbols remain under their original licenses.
