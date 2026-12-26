import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';

final _english = lookupAppLocalizations(const Locale('en'));

/// The texts of the app in the current language, for code without a
/// [BuildContext]. Widgets use `context.loc`, which also rebuilds them when
/// the language changes.
AppLocalizations get appLoc => _current ?? _english;
AppLocalizations? _current;

/// Called by the app whenever its language is known or has changed.
set appLoc(AppLocalizations value) => _current = value;

extension BuildContextLoc on BuildContext {
  /// The texts of the app in the current language.
  ///
  /// English where nothing provides localizations, such as an overlay above
  /// the [WidgetsApp].
  AppLocalizations get loc =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? _english;

  /// Date and time as usual in the current language, in local time.
  String formatDateTime(DateTime time, {bool withYear = true}) {
    // The numbers in the texts use these digits too.
    DateFormat.useNativeDigitsByDefaultFor('bn', false);
    // The date formats of other languages are loaded with the localizations.
    final locale =
        Localizations.of<AppLocalizations>(
          this,
          AppLocalizations,
        )?.localeName ??
        'en_US';
    final date = withYear ? DateFormat.yMMMd(locale) : DateFormat.MMMd(locale);
    return date.add_jm().format(time.toLocal());
  }
}
