# Contributing

Thank you for helping with rimlauncher. The project is licensed under GPLv3, and every contribution is accepted under the same license.

## Branches

- dev: active development.
- v0.x-beta tags: pre-release builds.
- main: v1.0.0 and later only.

## Rules

- No comments in any file. Run bash tools/check_comments.sh before opening a pull request.
- No shell or ADB commands embedded in source code.
- Never commit keystores, personal paths or cached device artifacts.
- Keep UI, state and settings in Flutter and Dart.
- Keep gesture math, app indexing, icon caching and configuration schemas in Rust.
- Keep Kotlin limited to Android SDK APIs that cannot be reached otherwise.
- Avoid Context leaks and heap allocations in gesture hot paths.

## Pull requests

- Keep each change scoped to the active milestone.
- Update CHANGELOG.md, and note any ABI change whenever an FFI or JNI signature changes.
- Make sure flutter test passes and the Rust core builds.
