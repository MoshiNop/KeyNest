# Development

## Tools

- Flutter 3.47.0 (stable), the version used in CI
- Git

| Target | Also needed |
| :--- | :--- |
| Android | Android SDK 36, NDK 28.2.13676358, Java 17 |
| Windows | Visual Studio 2022 with *Desktop development with C++* |
| iOS, macOS | Xcode and CocoaPods |
| Linux | `clang cmake ninja-build pkg-config libgtk-3-dev libsecret-1-dev libkeybinder-3.0-dev` |

## Set up and run

```bash
git clone https://github.com/MoshiNop/KeyNest.git
cd KeyNest/keynest
flutter pub get
flutter run -d windows   # or android, chrome, linux, macos, ios
```

Run `flutter pub get` in `autofill_shared`, `autofill_module` and `deps/autofill_service` as well if you work on them. Google Drive and Dropbox need client ids, see [Configuration](../reference/configuration.md#cloud-client-ids).

## Test

```bash
cd keynest
flutter analyze
flutter test                                      # all tests
flutter test test/password_generator_test.dart    # one file
flutter test --coverage                           # coverage/lcov.info
```

The other packages have their own tests:

```bash
cd autofill_shared && dart test
cd autofill_module && dart run tool/generate_test_vault.dart 50 2 && flutter test
```

`keynest/test/util/test_util.dart` contains shared fixtures and mocks. [`ci.yml`](../../.github/workflows/ci.yml) runs the analysis and all tests on every push and pull request to `main`.

## Generated code

Generated files are committed. After a change to models, mocks or translations, run in `keynest/`:

```bash
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
```

---

[Documentation](../README.md) • Next: [Architecture](architecture.md)
