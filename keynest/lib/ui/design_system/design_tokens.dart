import 'package:flutter/material.dart';

/// KeyNest Design Tokens defining cohesive colors, spacing, corner radii,
/// and motion physics across the application.
class KeyNestTokens {
  // Brand Colors
  static const Color brandBlue = Color(0xFF2F56D9);
  static const Color brandTeal = Color(0xFF2F56D9);

  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF2F56D9);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFFE6ECFD);
  static const Color lightOnPrimaryContainer = Color(0xFF1F3C9E);
  static const Color lightSecondary = Color(0xFF545C6B);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFE9ECF2);
  static const Color lightOnSecondaryContainer = Color(0xFF333A47);
  static const Color lightIcon = Color(0xFF545C6B);
  static const Color lightTertiary = Color(0xFF6D5677);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightTertiaryContainer = Color(0xFFF6D9FF);
  static const Color lightOnTertiaryContainer = Color(0xFF271430);
  static const Color lightError = Color(0xFFC4262E);
  static const Color lightErrorContainer = Color(0xFFFCE5E5);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightOnErrorContainer = Color(0xFF410002);
  static const Color lightWarning = Color(0xFF7C5800);
  static const Color lightWarningContainer = Color(0xFFFFDEA8);
  static const Color lightOnWarningContainer = Color(0xFF271900);
  static const Color lightSuccess = Color(0xFF286C2A);
  static const Color lightSuccessContainer = Color(0xFFABF5A3);
  static const Color lightOnSuccessContainer = Color(0xFF002204);
  static const Color lightBackground = Color(0xFFF6F7F9);
  static const Color lightOnBackground = Color(0xFF171A21);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF171A21);
  static const Color lightSurfaceVariant = Color(0xFFECEEF3);
  static const Color lightOnSurfaceVariant = Color(0xFF545C6B);
  static const Color lightOutline = Color(0xFF6B7382);
  static const Color lightOutlineVariant = Color(0xFFE3E6EC);
  static const Color lightInverseSurface = Color(0xFF2F3033);
  static const Color lightInverseOnSurface = Color(0xFFF1F0F4);
  static const Color lightInversePrimary = Color(0xFFA8C7FA);

  // Primary Accent Color (#A8C7FA)
  static const Color primaryAccent = Color(0xFF93AAFF);

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFF93AAFF);
  static const Color darkOnPrimary = Color(0xFF0D1A48);
  static const Color darkPrimaryContainer = Color(0xFF26325C);
  static const Color darkOnPrimaryContainer = Color(0xFFDCE4FF);
  static const Color darkSecondary = Color(0xFFBCC7DB);
  static const Color darkOnSecondary = Color(0xFF263141);
  static const Color darkSecondaryContainer = Color(0xFF282D37);
  static const Color darkOnSecondaryContainer = Color(0xFFD5D9E2);
  static const Color darkTertiary = Color(0xFFD9BDE3);
  static const Color darkOnTertiary = Color(0xFF3D2946);
  static const Color darkTertiaryContainer = Color(0xFF543F5E);
  static const Color darkOnTertiaryContainer = Color(0xFFF6D9FF);
  static const Color darkError = Color(0xFFFFB4AB);
  static const Color darkErrorContainer = Color(0xFF93000A);
  static const Color darkOnError = Color(0xFF690005);
  static const Color darkOnErrorContainer = Color(0xFFFFDAD6);
  static const Color darkWarning = Color(0xFFF5BD48);
  static const Color darkWarningContainer = Color(0xFF5F4100);
  static const Color darkOnWarningContainer = Color(0xFFFFDEA8);
  static const Color darkSuccess = Color(0xFF90D889);
  static const Color darkSuccessContainer = Color(0xFF0D5316);
  static const Color darkOnSuccessContainer = Color(0xFFABF5A3);
  static const Color darkBackground = Color(0xFF111318);
  static const Color darkOnBackground = Color(0xFFE7E9EE);
  static const Color darkSurface = Color(0xFF191C22);
  static const Color darkOnSurface = Color(0xFFE7E9EE);
  static const Color darkSurfaceVariant = Color(0xFF22262E);
  static const Color darkOnSurfaceVariant = Color(0xFF9FA7B5);
  static const Color darkOutline = Color(0xFF808896);
  static const Color darkOutlineVariant = Color(0xFF2B3039);
  static const Color darkInverseSurface = Color(0xFFE4E6EC);
  static const Color darkInverseOnSurface = Color(0xFF111318);
  static const Color darkInversePrimary = Color(0xFF005FAC);

  // Entry & Container Outlines
  static const Color entryBorderLight = Color(0xFFE3E6EC);
  static const Color entryBorderDark = Color(0xFF2B3039);

  // Semantic & Convenience Color Aliases
  static const Color primary = lightPrimary;
  static const Color accent = brandBlue;
  static const Color success = lightSuccess;
  static const Color successDark = darkSuccess;
  static const Color warning = lightWarning;
  static const Color error = lightError;
  static const Color info = brandBlue;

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

  // Desktop shell planes. The window is built from three tonal steps
  // (sidebar, list, detail) instead of floating cards.
  static const Color sidebarLight = Color(0xFFEBEDF2);
  static const Color sidebarDark = Color(0xFF0C0E12);
  static const Color listPaneLight = Color(0xFFFFFFFF);
  static const Color listPaneDark = Color(0xFF15181D);
  static const Color hoverLight = Color(0x0D171A21);
  static const Color hoverDark = Color(0x0FFFFFFF);
  static const Color favorite = Color(0xFFE0A100);

  static Color sidebar(bool isDark) => isDark ? sidebarDark : sidebarLight;
  static Color listPane(bool isDark) => isDark ? listPaneDark : listPaneLight;
  static Color hover(bool isDark) => isDark ? hoverDark : hoverLight;
  static Color hairline(bool isDark) =>
      isDark ? darkOutlineVariant : lightOutlineVariant;

  /// Fill behind the selected row. Tinted rather than solid so the row's own
  /// text and icon keep their colors.
  static Color selection(bool isDark) =>
      isDark ? darkPrimaryContainer : lightPrimaryContainer;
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
  static const double radiusCard = 10.0;
  static const double radiusCompact = 8.0;
  static const double radiusSettings = 10.0;
  static const double radiusSection = 10.0;
  static const double radiusPill = 999.0;
  static const double radiusSheet = 16.0;
  static const double radiusDialog = 14.0;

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
  static const double sheetSideInset = 8.0;
  static const double contentMaxWidth = 640.0;

  // Border & Outline Constants
  static const double borderWidth = 1.0;
  static const double tintedBorderAlpha = 0.25;

  // Motion & Animation
  static const Duration durationShort = Duration(milliseconds: 180);
  static const Duration durationNormal = Duration(milliseconds: 220);
  static const Duration durationScreenEnter = Duration(milliseconds: 320);
  static const Duration durationSlideDown = Duration(milliseconds: 220);
  static const double dialogInitialScale = 0.92;
  static const double pressedScale = 0.97;
  static const double disabledAlpha = 0.38;

  // Curves matching smooth emphasized spring easing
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
