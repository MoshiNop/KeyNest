# Configuration

## Cloud client ids

Copy `keynest/cloud_config.json.example` to `keynest/cloud_config.json`, fill in your ids and pass the file to every build or run command:

```bash
flutter run --dart-define-from-file=cloud_config.json
```

| Key | Needed for |
| :--- | :--- |
| `KEYNEST_GOOGLE_WEB_CLIENT_ID` | Google Drive on Android and web |
| `KEYNEST_GOOGLE_DESKTOP_CLIENT_ID` | Google Drive on desktop |
| `KEYNEST_GOOGLE_DESKTOP_CLIENT_SECRET` | Google Drive on desktop, if the client has a secret |
| `KEYNEST_DROPBOX_APP_KEY` | Dropbox |
| `KEYNEST_DROPBOX_REDIRECT_URI` | Dropbox, optional |

Git ignores `cloud_config.json`. Never commit it. WebDAV needs no configuration.

## Build flags

| Flag | Effect |
| :--- | :--- |
| `--dart-define=KEYNEST_PORTABLE=true` | Portable desktop build that stores its data next to the executable |

## Packaging

The MSIX settings are under `msix_config` in `keynest/pubspec.yaml`, the installer settings in `keynest/_tools/windows/KeyNestSetup.iss`. Both take the version from `pubspec.yaml`.

## Languages

KeyNest is available in English, Bengali, German, Spanish, French, Hindi and Brazilian Portuguese. It follows the system language unless another one is chosen in the settings.

Some texts stay in English on purpose: product names, technical terms, log messages, the autofill screens, and names stored in the vault. Built-in names are translated only for display (`lib/utils/stored_names.dart`), so a vault is the same in every language.

To add a language:

1. Translate `lib/l10n/app_en.arb` completely into `app_XX.arb` and run `flutter gen-l10n`.
2. Add the language to `lib/utils/app_languages.dart`, `android/app/src/main/res/xml/locales_config.xml`, `CFBundleLocalizations` in both `Info.plist` files and `languages` under `msix_config`.
3. Run `test/translations_test.dart` and `test/large_text_test.dart`.

---

[Documentation](../README.md)
