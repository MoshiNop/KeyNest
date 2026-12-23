import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';

final _logger = Logger('theme');

class KeyNestPalette {
  // Brand Colors
  static const Color primary = KeyNestTokens.lightPrimary;
  static const Color primaryHover = Color(0xFF3140CF);
  static const Color primaryLight = KeyNestTokens.lightPrimary;
  static const Color primaryContainerLight =
      KeyNestTokens.lightPrimaryContainer;
  static const Color onPrimaryContainerLight =
      KeyNestTokens.lightOnPrimaryContainer;
  static const Color accent = KeyNestTokens.brandBlue;
  static const Color primaryAccent = KeyNestTokens.primaryAccent;
  static const Color lightIcon = KeyNestTokens.lightIcon;

  // Backgrounds & Surfaces (Soft Light Scheme)
  static const Color bgLight = KeyNestTokens.lightBackground;
  static const Color surfaceLight = KeyNestTokens.lightSurface;
  static const Color surfaceContainerLight = KeyNestTokens.lightSurfaceVariant;
  static const Color cardLight = KeyNestTokens.lightSurface;
  static const Color cardBorderLight = KeyNestTokens.entryBorderLight;
  static const Color entryBorderLight = KeyNestTokens.entryBorderLight;
  static const Color dividerLight = KeyNestTokens.entryBorderLight;

  // Dark Mode (Slate Dark Scheme)
  static const Color bgDark = KeyNestTokens.darkBackground;
  static const Color surfaceDark = KeyNestTokens.darkSurface;
  static const Color surfaceContainerDark = KeyNestTokens.darkSurfaceVariant;
  static const Color cardDark = KeyNestTokens.darkSurface;
  static const Color cardBorderDark = KeyNestTokens.darkOutlineVariant;
  static const Color entryBorderDark = KeyNestTokens.entryBorderDark;
  static const Color primaryDark = KeyNestTokens.darkPrimary;
  static const Color onPrimaryDark = KeyNestTokens.darkOnPrimary;
  static const Color primaryContainerDark = KeyNestTokens.darkPrimaryContainer;
  static const Color onPrimaryContainerDark =
      KeyNestTokens.darkOnPrimaryContainer;

  // Functional / Status Semantic Tones
  static const Color success = KeyNestTokens.lightSuccess;
  static const Color successDark = KeyNestTokens.darkSuccess;
  static const Color successContainer = KeyNestTokens.lightSuccessContainer;
  static const Color successContainerDark = KeyNestTokens.darkSuccessContainer;
  static const Color warning = KeyNestTokens.lightWarning;
  static const Color warningDark = KeyNestTokens.darkWarning;
  static const Color warningContainerDark = KeyNestTokens.darkWarningContainer;
  static const Color warningContainer = KeyNestTokens.lightWarningContainer;
  static const Color error = KeyNestTokens.lightError;
  static const Color errorDark = KeyNestTokens.darkError;
  static const Color errorContainer = KeyNestTokens.lightErrorContainer;
  static const Color errorContainerDark = KeyNestTokens.darkErrorContainer;
  static const Color info = KeyNestTokens.brandBlue;
  static const Color infoContainer = KeyNestTokens.lightPrimaryContainer;

  /// Theme-aware primary foreground color providing high contrast in light and dark modes.
  static Color primaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? KeyNestTokens.darkPrimary
        : KeyNestTokens.lightPrimary;
  }

  static Color primaryColorFor(bool isDark) {
    return isDark ? KeyNestTokens.darkPrimary : KeyNestTokens.lightPrimary;
  }

  /// Theme-aware error foreground color providing high contrast in light and dark modes.
  static Color errorColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? KeyNestTokens.darkError
        : KeyNestTokens.lightError;
  }

  static Color errorColorFor(bool isDark) {
    return isDark ? KeyNestTokens.darkError : KeyNestTokens.lightError;
  }

  /// Theme-aware success foreground color providing high contrast in light and dark modes.
  static Color successColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? KeyNestTokens.darkSuccess
        : KeyNestTokens.lightSuccess;
  }

  static Color successColorFor(bool isDark) {
    return isDark ? KeyNestTokens.darkSuccess : KeyNestTokens.lightSuccess;
  }

  /// Theme-aware warning foreground color providing high contrast in light and dark modes.
  static Color warningColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? KeyNestTokens.darkWarning
        : KeyNestTokens.lightWarning;
  }

  static Color warningColorFor(bool isDark) {
    return isDark ? KeyNestTokens.darkWarning : KeyNestTokens.lightWarning;
  }

  // Text
  static const Color textPrimaryLight = KeyNestTokens.lightOnBackground;
  static const Color textSecondaryLight = KeyNestTokens.lightOnSurfaceVariant;
  static const Color textTertiaryLight = KeyNestTokens.lightOutline;

  static const Color textPrimaryDark = KeyNestTokens.darkOnBackground;
  static const Color textSecondaryDark = KeyNestTokens.darkOnSurfaceVariant;
  static const Color textTertiaryDark = KeyNestTokens.darkOutline;
}

class KeyNestShapes {
  static const double radiusPill = KeyNestTokens.radiusPill;
  static const double radiusSheet = KeyNestTokens.radiusSheet;
  static const double radiusDialog = KeyNestTokens.radiusDialog;
  static const double radiusCard = KeyNestTokens.radiusCard;
  static const double radiusCompact = KeyNestTokens.radiusCompact;
  static const double radiusSection = KeyNestTokens.radiusSection;
  static const double radiusInput = KeyNestTokens.radiusCompact;
  static const double radiusButton = KeyNestTokens.radiusCard;
  static const double radiusChip = KeyNestTokens.radiusCompact;
  static const double radiusIcon = KeyNestTokens.radiusCompact;
}

class KeyNestTheme {
  @NonNls
  static const monoFontFamily = 'JetBrainsMono';

  static const int _primaryColorValue = 0xFF3A49E8;
  static const Color primaryColor = KeyNestPalette.primary;
  static const Color linkColor = primaryColor;
  static const MaterialColor primarySwatch = MaterialColor(
    _primaryColorValue,
    <int, Color>{
      50: Color(0xFFF0EFFF),
      100: Color(0xFFDEE1FF),
      200: Color(0xFFBAC3FF),
      300: Color(0xFF95A6FF),
      400: Color(0xFF6377F6),
      500: Color(0xFF3A49E8),
      600: Color(0xFF3140CF),
      700: Color(0xFF2835B0),
      800: Color(0xFF1B2A9A),
      900: Color(0xFF14237F),
    },
  );

  static const defaultFileColors = [
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.lightBlue,
    Colors.cyan,
    primaryColor,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.lime,
    Colors.yellow,
    Colors.amber,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,
    Colors.black,
  ];
  static const defaultColorOrder = [
    Colors.teal,
    Colors.orange,
    Colors.blueGrey,
    Colors.deepPurple,
  ];
}

abstract class Breakpoints {
  static const TABLET_WIDTH = 720;
}

final keyNestLightTheme = createTheme();
final keyNestDarkTheme = createDarkTheme();

ThemeData _customize(ThemeData base) {
  const transitions = KeyNestPageTransitionsBuilder();
  return base.copyWith(
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        // iOS keeps its own transition, which carries the back swipe.
        ...const PageTransitionsTheme().builders,
        TargetPlatform.android: transitions,
        TargetPlatform.windows: transitions,
        TargetPlatform.linux: transitions,
        TargetPlatform.macOS: transitions,
      },
    ),
  );
}

bool _addedFontLicenses = false;

void _addFontLicenses() {
  if (_addedFontLicenses) {
    return;
  }
  _addedFontLicenses = true;
  LicenseRegistry.addLicense(() async* {
    for (final (name, path) in [
      (nonNls('fonts_google_sans_flex'), 'google_sans_flex/OFL.txt'),
      (nonNls('fonts_inter'), 'Inter-LICENSE.txt'),
      (nonNls('material_symbols'), 'material_symbols/LICENSE.txt'),
    ]) {
      final license = await rootBundle.loadString('assets/fonts/$path');
      yield LicenseEntryWithLineBreaks([name], license);
    }
  });
}

Typography _getTypography() {
  if (defaultTargetPlatform == TargetPlatform.macOS &&
      // macos 10.15 -> darwin 19.0
      // https://en.wikipedia.org/wiki/MacOS_Mojave#Release_history
      // https://en.wikipedia.org/wiki/MacOS_Catalina#Release_history
      !_isDarwinVersion(minimumMajor: 19, minimumMinor: 0)) {
    return Typography.material2018(
      platform: defaultTargetPlatform,
      black: Typography.blackCupertino.apply(fontFamily: nonNls('Inter')),
      white: Typography.whiteCupertino.apply(fontFamily: nonNls('Inter')),
    );
  } else {
    _logger.info(
      'using default theme $defaultTargetPlatform -- ${KeyNestPlatform.operatingSystemVersion}',
    );
    return Typography.material2021(platform: defaultTargetPlatform);
  }
}

final macOsVersionPattern = RegExp(r'Darwin (\d+)\.(\d+)');

bool _isDarwinVersion({required int minimumMajor, required int minimumMinor}) {
  final match = macOsVersionPattern.firstMatch(
    KeyNestPlatform.operatingSystemVersion,
  );
  if (match == null) {
    _logger.severe(
      'Unable to parse mac os version ${KeyNestPlatform.operatingSystemVersion}',
    );
    return false;
  }
  final major = int.parse(match.group(1)!);
  final minor = int.parse(match.group(2)!);
  _logger.info(
    'Parsed ${KeyNestPlatform.operatingSystemVersion} as $major.$minor',
  );
  _logger.finest(
    'Parsed ${KeyNestPlatform.operatingSystemVersion} as $major.$minor',
  );
  return major > minimumMajor ||
      (major == minimumMajor && minor >= minimumMinor);
}

ThemeData createTheme() => _buildTheme(Brightness.light);

ThemeData createDarkTheme() => _buildTheme(Brightness.dark);

@NonNls
const _uiFontFamily = 'GoogleSansFlex';

/// Rounded cut of the same typeface, for headings.
@NonNls
const _headingFontFamily = 'GoogleSansFlexRounded';

/// Google Sans Flex has no Greek or Cyrillic; Inter does.
@NonNls
const _fallbackFonts = ['Inter'];

/// Component text styles replace the inherited style instead of merging with
/// it, so they have to name the font themselves. Without it button and chip
/// labels fall back to the system font.
TextStyle _label(double size, [FontWeight weight = FontWeight.w600]) =>
    TextStyle(
      fontFamily: _uiFontFamily,
      fontFamilyFallback: _fallbackFonts,
      fontSize: size,
      fontWeight: weight,
      letterSpacing: 0,
      height: 1.25,
    );

TextStyle _heading(double size, [FontWeight weight = FontWeight.w600]) =>
    _label(size, weight).copyWith(fontFamily: _headingFontFamily);

/// Type scale. Headings are large, rounded and set a little tighter; everything
/// meant to be read or scanned stays plain.
TextTheme _textTheme() {
  TextStyle heading(double size, FontWeight weight, double height) =>
      _heading(size, weight).copyWith(height: height, letterSpacing: size * -0.012);
  TextStyle body(double size, FontWeight weight, double height) =>
      _label(size, weight).copyWith(height: height);
  final bump = KeyNestPlatform.isDesktopOrWeb ? 0.0 : 1.0;
  return TextTheme(
    displayLarge: heading(46, FontWeight.w600, 1.1),
    displayMedium: heading(38, FontWeight.w600, 1.12),
    displaySmall: heading(32, FontWeight.w600, 1.15),
    headlineLarge: heading(28, FontWeight.w600, 1.2),
    headlineMedium: heading(24, FontWeight.w600, 1.2),
    headlineSmall: heading(21, FontWeight.w600, 1.25),
    titleLarge: heading(17.5 + bump, FontWeight.w600, 1.3),
    titleMedium: body(14.5 + bump, FontWeight.w500, 1.35),
    titleSmall: body(13.5 + bump, FontWeight.w500, 1.35),
    bodyLarge: body(14.5 + bump, FontWeight.w400, 1.45),
    bodyMedium: body(14 + bump / 2, FontWeight.w400, 1.45),
    bodySmall: body(12.5 + bump / 2, FontWeight.w400, 1.4),
    labelLarge: body(13.5 + bump, FontWeight.w500, 1.3),
    labelMedium: body(12.5 + bump / 2, FontWeight.w500, 1.3),
    labelSmall: body(11.5, FontWeight.w500, 1.3),
  );
}

ThemeData _buildTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final isDesktop = KeyNestPlatform.isDesktopOrWeb;
  _addFontLicenses();

  final primary = KeyNestTokens.primaryColorFor(isDark);
  final onPrimary = isDark ? KeyNestTokens.darkOnPrimary : Colors.white;
  final background = isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight;
  final surface = isDark
      ? KeyNestPalette.surfaceDark
      : KeyNestPalette.surfaceLight;
  final surfaceVariant = isDark
      ? KeyNestPalette.surfaceContainerDark
      : KeyNestPalette.surfaceContainerLight;
  final text = KeyNestTokens.textPrimaryFor(isDark);
  final textSecondary = KeyNestTokens.textSecondaryFor(isDark);
  final textTertiary = KeyNestTokens.textTertiaryFor(isDark);
  final hairline = KeyNestTokens.hairline(isDark);
  // One step stronger than the hairline, for controls that must read as
  // operable: inputs, outlined buttons.
  final controlBorder = isDark
      ? const Color(0xFF3F3F49)
      : const Color(0xFFD2D2DC);
  final raised = isDark ? const Color(0xFF17171B) : const Color(0xFFF7F7FA);

  final colorScheme =
      (isDark ? const ColorScheme.dark() : const ColorScheme.light()).copyWith(
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: isDark
            ? KeyNestPalette.primaryContainerDark
            : KeyNestPalette.primaryContainerLight,
        onPrimaryContainer: isDark
            ? KeyNestPalette.onPrimaryContainerDark
            : KeyNestPalette.onPrimaryContainerLight,
        secondary: isDark
            ? KeyNestTokens.darkSecondary
            : KeyNestTokens.lightSecondary,
        onSecondary: isDark
            ? KeyNestTokens.darkOnSecondary
            : KeyNestTokens.lightOnSecondary,
        tertiary: isDark
            ? KeyNestTokens.darkTertiary
            : KeyNestTokens.lightTertiary,
        onTertiary: isDark
            ? KeyNestTokens.darkOnTertiary
            : KeyNestTokens.lightOnTertiary,
        tertiaryContainer: isDark
            ? KeyNestTokens.darkTertiaryContainer
            : KeyNestTokens.lightTertiaryContainer,
        onTertiaryContainer: isDark
            ? KeyNestTokens.darkOnTertiaryContainer
            : KeyNestTokens.lightOnTertiaryContainer,
        secondaryContainer: isDark
            ? KeyNestPalette.primaryContainerDark
            : KeyNestPalette.primaryContainerLight,
        onSecondaryContainer: isDark
            ? KeyNestPalette.onPrimaryContainerDark
            : KeyNestPalette.onPrimaryContainerLight,
        surface: surface,
        onSurface: text,
        onSurfaceVariant: textSecondary,
        surfaceContainerLowest: background,
        surfaceContainerLow: surface,
        surfaceContainer: raised,
        surfaceContainerHigh: raised,
        surfaceContainerHighest: surfaceVariant,
        surfaceTint: Colors.transparent,
        outline: hairline,
        outlineVariant: hairline,
        error: KeyNestTokens.errorColorFor(isDark),
        onError: isDark ? KeyNestTokens.darkOnError : Colors.white,
        errorContainer: isDark
            ? KeyNestPalette.errorContainerDark
            : KeyNestPalette.errorContainer,
        onErrorContainer: isDark
            ? KeyNestTokens.darkOnErrorContainer
            : KeyNestTokens.lightOnErrorContainer,
      );

  // Buttons are pills that square off while held down. Material animates
  // between the two shapes by itself.
  const pill = StadiumBorder();
  const pressedShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(10)),
  );
  final buttonShape = WidgetStateProperty.resolveWith<OutlinedBorder>(
    (states) => states.contains(WidgetState.pressed) ? pressedShape : pill,
  );
  // Desktop density is compact, which takes 8 px off the height below.
  final buttonSize = Size(64, isDesktop ? 46 : 50);
  final buttonPadding = EdgeInsets.symmetric(horizontal: isDesktop ? 20 : 24);
  final buttonText = _label(isDesktop ? 13.5 : 15, FontWeight.w500);

  OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(KeyNestShapes.radiusInput),
        borderSide: BorderSide(color: color, width: width),
      );

  Color? selected(Set<WidgetState> states, Color on, Color off, Color dis) =>
      states.contains(WidgetState.disabled)
      ? dis
      : (states.contains(WidgetState.selected) ? on : off);
  final disabledFill = isDark
      ? const Color(0xFF34343D)
      : const Color(0xFFD9D9E2);
  final uncheckedOutline = isDark
      ? const Color(0xFF94A3B8)
      : const Color(0xFF73777F);

  return _customize(
    ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: _uiFontFamily,
      colorScheme: colorScheme,
      primarySwatch: KeyNestTheme.primarySwatch,
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      canvasColor: surface,
      dividerColor: hairline,
      typography: _getTypography(),
      textTheme: _textTheme(),
      // Ink ripples are a touch idiom. Desktop gets instant hover and press
      // fills instead.
      splashFactory: isDesktop
          ? NoSplash.splashFactory
          : InkSparkle.splashFactory,
      hoverColor: KeyNestTokens.hover(isDark),
      highlightColor: isDesktop ? KeyNestTokens.hover(isDark) : null,
      focusColor: primary.withValues(alpha: 0.12),
      iconTheme: IconThemeData(color: textSecondary),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primary,
        selectionColor: primary.withValues(alpha: isDark ? 0.32 : 0.22),
        selectionHandleColor: primary,
      ),
      dividerTheme: DividerThemeData(color: hairline, thickness: 1, space: 1),
      scrollbarTheme: ScrollbarThemeData(
        thickness: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.hovered) ? 8 : 6,
        ),
        radius: const Radius.circular(4),
        crossAxisMargin: 2,
        mainAxisMargin: 2,
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => textTertiary.withValues(
            alpha: states.contains(WidgetState.hovered) ? 0.6 : 0.35,
          ),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 500),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF3A3A43) : const Color(0xFF26262C),
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: _label(12, FontWeight.w500).copyWith(color: Colors.white),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: textSecondary,
        titleTextStyle: _label(
          isDesktop ? 13.5 : 15,
          FontWeight.w500,
        ).copyWith(color: text, height: 1.35),
        subtitleTextStyle: _label(
          isDesktop ? 12 : 13,
          FontWeight.w400,
        ).copyWith(color: textSecondary, height: 1.35),
      ),
      chipTheme: ChipThemeData(
        side: BorderSide(color: hairline),
        backgroundColor: surfaceVariant,
        selectedColor: colorScheme.primaryContainer,
        labelStyle: _label(12.5, FontWeight.w500).copyWith(color: text),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KeyNestShapes.radiusCard),
        ),
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: text,
        centerTitle: false,
        toolbarHeight: isDesktop ? 60 : 64,
        titleTextStyle: _heading(
          isDesktop ? 19 : 22,
          FontWeight.w600,
        ).copyWith(color: text, letterSpacing: -0.2),
        iconTheme: IconThemeData(color: textSecondary, size: isDesktop ? 20 : 24),
        actionsIconTheme: IconThemeData(
          color: textSecondary,
          size: isDesktop ? 20 : 24,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        elevation: 3,
        focusElevation: 3,
        hoverElevation: 5,
        highlightElevation: 1,
        sizeConstraints: const BoxConstraints.tightFor(width: 64, height: 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: raised,
        surfaceTintColor: Colors.transparent,
        elevation: 16,
        shadowColor: Colors.black.withValues(alpha: isDark ? 0.7 : 0.35),
        titleTextStyle: _heading(
          isDesktop ? 20 : 22,
          FontWeight.w600,
        ).copyWith(color: text, letterSpacing: -0.2),
        contentTextStyle: _label(
          isDesktop ? 13.5 : 14.5,
          FontWeight.w400,
        ).copyWith(color: textSecondary, height: 1.45),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KeyNestShapes.radiusDialog),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: raised,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: isDark ? 0.6 : 0.25),
        labelTextStyle: WidgetStatePropertyAll(
          _label(isDesktop ? 13 : 14.5, FontWeight.w500).copyWith(color: text),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KeyNestShapes.radiusCard),
          // The shadow does not show on dark ground.
          side: isDark ? BorderSide(color: hairline) : BorderSide.none,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: raised,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(KeyNestShapes.radiusSheet),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        width: isDesktop ? 380 : null,
        backgroundColor: isDark
            ? const Color(0xFF2F2F37)
            : const Color(0xFF26262C),
        contentTextStyle: _label(
          13,
          FontWeight.w500,
        ).copyWith(color: Colors.white, height: 1.4),
        actionTextColor: const Color(0xFFBAC3FF),
        closeIconColor: Colors.white70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: isDesktop ? 6 : 4,
        insetPadding: isDesktop
            ? const EdgeInsets.only(bottom: 24)
            : const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        showCloseIcon: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF1B1B20) : Colors.white,
        hoverColor: Colors.transparent,
        contentPadding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 12 : 16,
          vertical: isDesktop ? 15 : 17,
        ),
        hintStyle: _label(
          isDesktop ? 13.5 : 15,
          FontWeight.w400,
        ).copyWith(color: textTertiary),
        labelStyle: _label(
          isDesktop ? 13.5 : 15,
          FontWeight.w400,
        ).copyWith(color: textSecondary),
        helperStyle: _label(
          12,
          FontWeight.w400,
        ).copyWith(color: textSecondary),
        errorStyle: _label(
          12,
          FontWeight.w400,
        ).copyWith(color: colorScheme.error),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
        border: inputBorder(controlBorder),
        enabledBorder: inputBorder(controlBorder),
        disabledBorder: inputBorder(hairline),
        focusedBorder: inputBorder(primary, 2),
        errorBorder: inputBorder(colorScheme.error),
        focusedErrorBorder: inputBorder(colorScheme.error, 2),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          minimumSize: buttonSize,
          padding: buttonPadding,
          textStyle: buttonText,
        ).copyWith(shape: buttonShape),
      ),
      filledButtonTheme: FilledButtonThemeData(
        // No colors here: they would also paint over the tonal variant.
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          textStyle: buttonText,
        ).copyWith(shape: buttonShape),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          backgroundColor: surface,
          side: BorderSide(color: controlBorder),
          minimumSize: buttonSize,
          padding: buttonPadding,
          textStyle: buttonText,
        ).copyWith(shape: buttonShape),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          textStyle: buttonText,
        ).copyWith(shape: buttonShape),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: textSecondary,
        ).copyWith(shape: buttonShape),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          textStyle: buttonText,
          selectedBackgroundColor: colorScheme.primaryContainer,
          selectedForegroundColor: colorScheme.onPrimaryContainer,
          side: BorderSide(color: controlBorder),
        ).copyWith(shape: buttonShape),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStatePropertyAll(onPrimary),
        fillColor: WidgetStateProperty.resolveWith(
          (states) =>
              selected(states, primary, Colors.transparent, disabledFill),
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(
            color: selected(
              states,
              primary,
              uncheckedOutline,
              isDark ? const Color(0xFF3F3F49) : disabledFill,
            )!,
            width: 2,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) =>
              selected(states, primary, uncheckedOutline, disabledFill),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: surfaceVariant,
        circularTrackColor: surfaceVariant,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: primary,
        inactiveTrackColor: isDark
            ? const Color(0xFF34343D)
            : const Color(0xFFDDE0F6),
        thumbColor: primary,
        overlayColor: primary.withValues(alpha: 0.12),
        activeTickMarkColor: Colors.transparent,
        inactiveTickMarkColor: Colors.transparent,
        // ignore: deprecated_member_use
        year2023: false,
        trackHeight: 14,
        thumbSize: const WidgetStatePropertyAll(Size(4, 38)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? onPrimary
              : (isDark ? const Color(0xFFAFB0BC) : const Color(0xFF6E6F7B)),
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? primary
              : (isDark ? const Color(0xFF2D2D35) : const Color(0xFFE4E4EB)),
        ),
        // The check mark grows the thumb, so on and off differ by more than
        // color.
        thumbIcon: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Icon(KeyNestSymbols.check, color: primary)
              : null,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.transparent
              : (isDark ? const Color(0xFF63646F) : const Color(0xFFA3A4AF)),
        ),
      ),
    ),
  );
}
