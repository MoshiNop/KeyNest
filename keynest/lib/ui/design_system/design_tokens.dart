import 'package:flutter/material.dart';

/// KeyNest Design Tokens defining cohesive colors, spacing, corner radii,
/// and motion physics across the application.
class KeyNestTokens {
  // Brand Colors. The blue belongs to the logo; controls use the primary below.
  static const Color brandBlue = Color(0xFF3A49E8);
  static const Color brandTeal = Color(0xFF00696C);

  // The accent is the Material 3 tonal palette of the brand color
  // (ColorScheme.fromSeed), which keeps its hue and drops most of its chroma.
  // Selected rows and tonal buttons use the calmer secondary container tones.

  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF545A92);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFE1E0F9);
  static const Color lightOnPrimaryContainer = Color(0xFF3C4279);
  static const Color lightSecondary = Color(0xFF585A72);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFE9EAF6);
  static const Color lightOnSecondaryContainer = Color(0xFF2A2D50);
  static const Color lightIcon = Color(0xFF5B5C68);
  static const Color lightTertiary = Color(0xFF8E4088);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightTertiaryContainer = Color(0xFFFFD7F5);
  static const Color lightOnTertiaryContainer = Color(0xFF580C56);
  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightErrorContainer = Color(0xFFFFDAD6);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightOnErrorContainer = Color(0xFF690005);
  static const Color lightWarning = Color(0xFF7C5800);
  static const Color lightWarningContainer = Color(0xFFFFDEA0);
  static const Color lightOnWarningContainer = Color(0xFF402D00);
  static const Color lightSuccess = Color(0xFF286C2A);
  static const Color lightSuccessContainer = Color(0xFFBDF2C1);
  static const Color lightOnSuccessContainer = Color(0xFF003913);
  static const Color lightBackground = Color(0xFFF4F4F8);
  static const Color lightOnBackground = Color(0xFF18181D);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF18181D);
  static const Color lightSurfaceVariant = Color(0xFFEBEBF1);
  static const Color lightOnSurfaceVariant = Color(0xFF5A5B67);
  static const Color lightOutline = Color(0xFF6E6F7B);
  static const Color lightOutlineVariant = Color(0xFFE4E4EB);
  static const Color lightInverseSurface = Color(0xFF26262C);
  static const Color lightInverseOnSurface = Color(0xFFF2EFF9);
  static const Color lightInversePrimary = Color(0xFFBDC2FF);

  static const Color primaryAccent = darkPrimary;

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFFBDC2FF);
  static const Color darkOnPrimary = Color(0xFF262B61);
  static const Color darkPrimaryContainer = Color(0xFF3A3C53);
  static const Color darkOnPrimaryContainer = Color(0xFFE1E0F9);
  static const Color darkSecondary = Color(0xFFC1C3EE);
  static const Color darkOnSecondary = Color(0xFF2A2D50);
  static const Color darkSecondaryContainer = Color(0xFF303247);
  static const Color darkOnSecondaryContainer = Color(0xFFE0E0FF);
  static const Color darkTertiary = Color(0xFFFFABF2);
  static const Color darkOnTertiary = Color(0xFF580C56);
  static const Color darkTertiaryContainer = Color(0xFF73286E);
  static const Color darkOnTertiaryContainer = Color(0xFFFFD7F5);
  static const Color darkError = Color(0xFFFFB4AB);
  static const Color darkErrorContainer = Color(0xFF93000A);
  static const Color darkOnError = Color(0xFF690005);
  static const Color darkOnErrorContainer = Color(0xFFFFDAD6);
  static const Color darkWarning = Color(0xFFF5BD48);
  static const Color darkWarningContainer = Color(0xFF5C4300);
  static const Color darkOnWarningContainer = Color(0xFFFFDEA0);
  static const Color darkSuccess = Color(0xFF90D889);
  static const Color darkSuccessContainer = Color(0xFF00531F);
  static const Color darkOnSuccessContainer = Color(0xFFB6F5BC);
  static const Color darkBackground = Color(0xFF111114);
  static const Color darkOnBackground = Color(0xFFECECF1);
  static const Color darkSurface = Color(0xFF1B1B20);
  static const Color darkOnSurface = Color(0xFFECECF1);
  static const Color darkSurfaceVariant = Color(0xFF28282F);
  static const Color darkOnSurfaceVariant = Color(0xFFAFB0BC);
  static const Color darkOutline = Color(0xFF8C8D99);
  static const Color darkOutlineVariant = Color(0xFF2D2D35);
  static const Color darkInverseSurface = Color(0xFFE4E1EA);
  static const Color darkInverseOnSurface = Color(0xFF303037);
  static const Color darkInversePrimary = lightPrimary;

  // Entry & Container Outlines
  static const Color entryBorderLight = Color(0xFFE4E4EB);
  static const Color entryBorderDark = Color(0xFF2D2D35);

  // Semantic & Convenience Color Aliases
  static const Color primary = lightPrimary;
  static const Color accent = lightPrimary;
  static const Color success = lightSuccess;
  static const Color successDark = darkSuccess;
  static const Color warning = lightWarning;
  static const Color error = lightError;
  static const Color info = lightPrimary;

  static Color primaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkPrimary
        : lightPrimary;
  }

  static Color primaryColorFor(bool isDark) {
    return isDark ? darkPrimary : lightPrimary;
  }

  static Color errorColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkError
        : lightError;
  }

  static Color errorColorFor(bool isDark) {
    return isDark ? darkError : lightError;
  }

  static Color successColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkSuccess
        : lightSuccess;
  }

  static Color successColorFor(bool isDark) {
    return isDark ? darkSuccess : lightSuccess;
  }

  static Color warningColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkWarning
        : lightWarning;
  }

  static Color warningColorFor(bool isDark) {
    return isDark ? darkWarning : lightWarning;
  }

  static const Color textPrimaryLight = lightOnBackground;
  static const Color textSecondaryLight = lightOnSurfaceVariant;
  static const Color textTertiaryLight = lightOutline;

  static const Color textPrimaryDark = darkOnBackground;
  static const Color textSecondaryDark = darkOnSurfaceVariant;
  static const Color textTertiaryDark = darkOutline;

  static const Color surfaceLight = lightSurface;
  static const Color surfaceDark = darkSurface;
  static const Color surfaceContainerLight = lightSurfaceVariant;
  static const Color surfaceContainerDark = darkSurfaceVariant;
  static const Color borderLight = entryBorderLight;
  static const Color borderDark = entryBorderDark;

  // Tonal planes: canvas (window and sidebar), pane, segment. Each step is a
  // lighter tone of the same hue, so nothing needs a border to stand apart.
  static const Color sidebarLight = Color(0xFFEBEBF1);
  static const Color sidebarDark = Color(0xFF0A0A0D);
  static const Color listPaneLight = Color(0xFFF4F4F8);
  static const Color listPaneDark = Color(0xFF111114);
  static const Color hoverLight = Color(0x0D171A21);
  static const Color hoverDark = Color(0x0FFFFFFF);
  static const Color favorite = Color(0xFFE0A100);

  /// Brand colors, only for the icon of the service itself.
  static const Color googleDrive = Color(0xFF1EA362);
  static const Color dropbox = Color(0xFF2F7BFF);
  static const Color webDav = Color(0xFF1290D9);

  static Color sidebar(bool isDark) => isDark ? sidebarDark : sidebarLight;
  static Color listPane(bool isDark) => isDark ? listPaneDark : listPaneLight;
  static Color hover(bool isDark) => isDark ? hoverDark : hoverLight;
  static Color hairline(bool isDark) =>
      isDark ? darkOutlineVariant : lightOutlineVariant;

  /// Fill behind the selected row.
  static Color selection(bool isDark) =>
      isDark ? darkPrimaryContainer : lightPrimaryContainer;
  static Color onSelection(bool isDark) =>
      isDark ? darkOnPrimaryContainer : lightOnPrimaryContainer;

  /// Fill of a list row or field row resting on a pane.
  static Color segment(bool isDark) => isDark ? darkSurface : lightSurface;
  static Color textPrimaryFor(bool isDark) =>
      isDark ? darkOnSurface : lightOnSurface;
  static Color textSecondaryFor(bool isDark) =>
      isDark ? darkOnSurfaceVariant : lightOnSurfaceVariant;
  static Color textTertiaryFor(bool isDark) => isDark ? darkOutline : lightOutline;

  // Pure Black Theme Surfaces
  static const Color pureBlackBackground = Color(0xFF000000);
  static const Color pureBlackSurface = Color(0xFF0B0C10);
  static const Color pureBlackCard = Color(0xFF131418);

  // Corner Radii
  static const double radiusCard = 20.0;
  static const double radiusCompact = 14.0;
  static const double radiusSettings = 20.0;
  static const double radiusSection = 20.0;
  static const double radiusPill = 999.0;
  static const double radiusSheet = 28.0;
  static const double radiusDialog = 28.0;

  // Segmented lists: the outer corners of a group are round, the corners
  // between its rows almost square, with a small gap instead of a divider.
  static const double radiusSegment = 3.0;
  static const double segmentGap = 1.0;

  /// Rounded panes of the desktop window.
  static const double radiusPane = 24.0;
  static const double paneGap = 8.0;

  // Touch Targets & Component Heights
  static const double minTouchTarget = 48.0;
  static const double tallTouchTarget = 52.0;
  static const double buttonHeightNormal = 48.0;
  static const double buttonHeightLarge = 52.0;
  static const double pillHeight = 36.0;
  static const double pillHeightLarge = 40.0;
  static const double glassButtonHeight = 48.0;
  static const double dialogButtonHeight = 52.0;
  static const double iconSizeSmall = 20.0;
  static const double iconSize = 24.0;
  static const double compactCardIconSize = 36.0;
  static const double compactCardGlyphSize = 20.0;

  // Insets & Spacing
  static const double contentPaddingSmall = 8.0;
  static const double contentPadding = 16.0;
  static const double contentPaddingMedium = 24.0;
  static const double contentPaddingExpanded = 32.0;
  static const double itemSpacing = 12.0;
  static const double compactCardSpacing = 6.0;
  static const double contentMaxWidth = 640.0;

  // Border & Outline Constants
  static const double borderWidth = 1.0;
  static const double tintedBorderAlpha = 0.25;

  // Motion & Animation. See KeyNestMotion for the springs.
  static const Duration durationShort = Duration(milliseconds: 180);
  static const Duration durationNormal = Duration(milliseconds: 240);
  static const Duration durationScreenEnter = Duration(milliseconds: 340);
  static const Duration durationSlideDown = Duration(milliseconds: 220);
  static const double dialogInitialScale = 0.92;
  static const double pressedScale = 0.97;
  static const double disabledAlpha = 0.38;

  static const Curve fastOutSlowIn = Curves.easeInOutCubicEmphasized;
  static const Curve linearOutSlowIn = Curves.easeOutCubic;
}

/// Semantic tones for status badges, tags, and highlights.
enum KeyNestSemanticTone {
  neutral,
  primary,
  success,
  warning,
  error;

  Color container(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case KeyNestSemanticTone.neutral:
        return isDark
            ? KeyNestTokens.darkSurfaceVariant
            : KeyNestTokens.lightSurfaceVariant;
      case KeyNestSemanticTone.primary:
        return isDark
            ? KeyNestTokens.darkPrimaryContainer
            : KeyNestTokens.lightPrimaryContainer;
      case KeyNestSemanticTone.success:
        return isDark
            ? KeyNestTokens.darkSuccessContainer
            : KeyNestTokens.lightSuccessContainer;
      case KeyNestSemanticTone.warning:
        return isDark
            ? KeyNestTokens.darkWarningContainer
            : KeyNestTokens.lightWarningContainer;
      case KeyNestSemanticTone.error:
        return isDark
            ? KeyNestTokens.darkErrorContainer
            : KeyNestTokens.lightErrorContainer;
    }
  }

  Color content(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case KeyNestSemanticTone.neutral:
        return isDark
            ? KeyNestTokens.darkOnSurfaceVariant
            : KeyNestTokens.lightOnSurfaceVariant;
      case KeyNestSemanticTone.primary:
        return isDark
            ? KeyNestTokens.darkOnPrimaryContainer
            : KeyNestTokens.lightOnPrimaryContainer;
      case KeyNestSemanticTone.success:
        return isDark
            ? KeyNestTokens.darkOnSuccessContainer
            : KeyNestTokens.lightOnSuccessContainer;
      case KeyNestSemanticTone.warning:
        return isDark
            ? KeyNestTokens.darkOnWarningContainer
            : KeyNestTokens.lightOnWarningContainer;
      case KeyNestSemanticTone.error:
        return isDark
            ? KeyNestTokens.darkOnErrorContainer
            : KeyNestTokens.lightOnErrorContainer;
    }
  }

  Color accent(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    switch (this) {
      case KeyNestSemanticTone.neutral:
        return isDark
            ? KeyNestTokens.darkOnSurfaceVariant
            : KeyNestTokens.lightOnSurfaceVariant;
      case KeyNestSemanticTone.primary:
        return isDark ? KeyNestTokens.darkPrimary : KeyNestTokens.lightPrimary;
      case KeyNestSemanticTone.success:
        return isDark ? KeyNestTokens.darkSuccess : KeyNestTokens.lightSuccess;
      case KeyNestSemanticTone.warning:
        return isDark ? KeyNestTokens.darkWarning : KeyNestTokens.lightWarning;
      case KeyNestSemanticTone.error:
        return isDark ? KeyNestTokens.darkError : KeyNestTokens.lightError;
    }
  }
}
