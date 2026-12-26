# Build and Release

Run all commands in `keynest/`. First create `cloud_config.json` with the [cloud client ids](../reference/configuration.md#cloud-client-ids).

## Version

Change one line in `pubspec.yaml`:

```yaml
version: 1.2.0
```

All platforms, installers and screens use it. Android derives its build number from it (1.2.0 becomes 10200) and refuses to install a lower one, so raise the version for every release. Do not add a `+3` suffix.

## Android

Create `android/key.properties`, or set `ANDROID_KEYSTORE_PATH`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS` and `ANDROID_KEY_PASSWORD`:

```properties
storeFile=/path/to/keynest-release.jks
storePassword=...
keyAlias=keynest
keyPassword=...
```

```bash
# Google Play bundle
flutter build appbundle --release --flavor playstore --dart-define-from-file=cloud_config.json

# One APK for all devices
flutter build apk --release --flavor playstore --dart-define-from-file=cloud_config.json

# One APK for each processor type
flutter build apk --release --flavor playstore --split-per-abi --dart-define-from-file=cloud_config.json
```

The files are in `build/app/outputs/`. To test a release build without a keystore, add `-PallowDebugSigningFallback=true`.

| Flavor | Application id | Use |
| :--- | :--- | :--- |
| `playstore` | `com.moshinop.keynest` | Google Play and GitHub releases |
| `playstoredev` | `….dev` | Internal tests |
| `sideload` | `….sideload` | Direct download; the About screen links to new APKs |
| `fdroid` | `….fdroid` | F-Droid, with `-t lib/env/fdroid.dart` |
| `amazon`, `huawei`, `samsungapps` | `….<flavor>` | Other stores |

## Windows

Delete `build/windows/x64/runner/Release` first, so that no old files are packed.

```bash
flutter build windows --release --dart-define-from-file=cloud_config.json
```

The app is the whole `Release` folder, not only `keynest.exe`.

**Installer** (needs [Inno Setup 6](https://jrsoftware.org/isinfo.php)):

```powershell
bash _tools/windows/create_release.sh
& "C:\Program Files (x86)\Inno Setup 6\ISCC.exe" _tools/windows/KeyNestSetup.iss
```

Output: `build/keynest/windows/setup/KeyNest-setup-<version>.exe`

**MSIX:** `dart run msix:create`. With `store: true` in `pubspec.yaml`, the package is unsigned and meant for the Microsoft Store.

**Signing:**

```powershell
signtool sign /fd sha256 /tr http://timestamp.digicert.com /td sha256 /f certificate.pfx /p <password> <file>
```

## Linux

```bash
flutter build linux --release --dart-define-from-file=cloud_config.json
tar czf keynest-linux-x64.tar.gz -C build/linux/x64/release/bundle .
```

Users need GTK 3, libsecret and keybinder 3.

## Web

```bash
flutter build web --release --dart-define-from-file=cloud_config.json
```

Serve `build/web/` over HTTPS.

## iOS and macOS

These builds need a Mac. Before the first release, replace the placeholders in the Xcode projects: the team id `YOURTEAMID` and the Google client ids `000000000000-placeholder`.

```bash
../autofill_module/build_ios_framework.sh    # autofill extension, before the iOS build
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist --dart-define-from-file=cloud_config.json
flutter build macos --release --dart-define-from-file=cloud_config.json
```

The scripts `build-ios.sh`, `build-macos.sh`, `notarize-macos.sh` and `upload-*.sh` in `_tools/` sign and publish these builds. Each one describes its use at the top of the file.

## Checklist

1. Raise the version.
2. Run `flutter analyze` and `flutter test`.
3. Build and sign the packages, then install and start each one.
4. Tag the commit, for example `v1.2.0`, and publish the files in a GitHub release.

---

[Documentation](../README.md)
