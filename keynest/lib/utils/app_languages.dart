import 'package:flutter/widgets.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';

/// Names of the supported languages, each in its own language, so that anyone
/// finds theirs while another one is active. Needs an entry for every ARB file
/// in `lib/l10n`.
const appLanguageNames = <String, String>{
  'en': 'English',
  'bn': 'বাংলা',
  'de': 'Deutsch',
  'es': 'Español',
  'fr': 'Français',
  'hi': 'हिन्दी',
  'pt': 'Português (Brasil)',
};

/// The stored language choice as a locale, or null to follow the system. A
/// language this version does not know also follows the system.
Locale? localeFromSetting(String? setting) {
  final code = setting?.split('_').first;
  for (final locale in AppLocalizations.supportedLocales) {
    if (locale.languageCode == code) {
      return locale;
    }
  }
  return null;
}

/// The language the app is shown in with this [setting].
Locale resolveAppLocale(String? setting, List<Locale> systemLocales) =>
    localeFromSetting(setting) ??
    basicLocaleListResolution(systemLocales, AppLocalizations.supportedLocales);
