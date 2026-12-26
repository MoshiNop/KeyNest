import 'package:flutter/widgets.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';

final _english = lookupAppLocalizations(const Locale('en'));

extension BuildContextLoc on BuildContext {
  /// The texts of the app in the current language.
  ///
  /// English where nothing provides localizations, such as an overlay above
  /// the [WidgetsApp].
  AppLocalizations get loc =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? _english;
}
