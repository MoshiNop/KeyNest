# Configuration & Environment Reference

This document covers build-time configuration variables, packaging specifications, and localization settings for KeyNest.

---

## 1. Build-Time Environment Flags

When invoking `flutter build` or `flutter run`, you can pass configuration flags via `--dart-define`:

| Flag | Default | Description |
| :--- | :--- | :--- |
| `KEYNEST_PORTABLE` | `false` | Builds the portable desktop variant (data kept next to the executable). |

Cloud provider client ids are supplied with `--dart-define-from-file=cloud_config.json`
(see `cloud_config.json.example`). There is no analytics flag: telemetry is not
configured in any build environment and nothing is sent.

There is no in-app updater on Windows: the WinSparkle integration and its
`KEYNEST_WIN_AUTOUPDATE` flag were removed. New versions are installed by
downloading a release package.

---

## 2. Windows MSIX Configuration (`pubspec.yaml`)

KeyNest defines MSIX packaging metadata directly in `keynest/pubspec.yaml`. The
package version is the app `version` from the top of the same file:

```yaml
msix_config:
  display_name: KeyNest
  publisher_display_name: KeyNest
  identity_name: KeyNest.PasswordManager
  publisher: CN=9A3091A5-8ED6-447B-8681-7F59FF7FE2BE
  logo_path: assets/images/app_icon_squircle.png
  start_menu_icon_path: assets/images/app_icon_squircle.png
  tile_icon_path: assets/images/app_icon_squircle.png
  icons_background_color: transparent
  architecture: x64
  capabilities: 'internetClient'
  store: true
  languages: 'en-us, bn-bd, de-de, es-es, fr-fr, hi-in, pt-br'
  file_extension: '.kdbx'
```

---

## 3. Localization Configuration (`l10n.yaml`)

Localization is generated from ARB files in `keynest/lib/l10n/`. The app ships
in English, Bengali, German, Spanish, French, Hindi and Brazilian Portuguese. It
follows the language of the system unless another one is chosen under
**Settings → Appearance → Language**.

English on purpose, in every language:

- product names, file formats and technical terms (KDBX, TOTP, PIN, URL, ...)
- names stored in the vault: categories, record types and template field names.
  Built-in categories and record types are only displayed translated
  (`lib/utils/stored_names.dart`), so vaults stay the same in all languages and
  apps
- log messages and technical error details
- the autofill screens, for now

To add a language, translate `app_en.arb` completely into `app_XX.arb`, run
`flutter gen-l10n`, and add the language to `lib/utils/app_languages.dart`,
`android/app/src/main/res/xml/locales_config.xml`, `CFBundleLocalizations` in
the iOS and macOS `Info.plist`, and the msix `languages` in `pubspec.yaml`.
`test/translations_test.dart` checks all of this, and `test/large_text_test.dart`
checks that the texts fit.

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-dir: lib/l10n-generated
```

---

[← Dependencies](dependencies.md) • [Reference Index](README.md) • [Compatibility Matrix →](compatibility.md)
