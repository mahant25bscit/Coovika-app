import 'package:material_ui/material_ui.dart';

/// Typography scale for Coovika.
///
/// The default platform font is kept for crisp rendering across Android and
/// web, while weights, letter spacing and line heights are tuned to feel
/// editorial and warm rather than technical.
abstract final class AppTypography {
  static TextTheme textTheme(ColorScheme colors) {
    return TextTheme(
      displayLarge: TextStyle(
        fontSize: 48,
        height: 1.12,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
        color: colors.onSurface,
      ),
      displayMedium: TextStyle(
        fontSize: 40,
        height: 1.14,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: colors.onSurface,
      ),
      displaySmall: TextStyle(
        fontSize: 34,
        height: 1.16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: colors.onSurface,
      ),
      headlineLarge: TextStyle(
        fontSize: 30,
        height: 1.2,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: colors.onSurface,
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        height: 1.22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: colors.onSurface,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        height: 1.26,
        fontWeight: FontWeight.w700,
        color: colors.onSurface,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        height: 1.3,
        fontWeight: FontWeight.w700,
        color: colors.onSurface,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: colors.onSurface,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        height: 1.35,
        fontWeight: FontWeight.w600,
        color: colors.onSurface,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 1.5,
        fontWeight: FontWeight.w400,
        color: colors.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.5,
        fontWeight: FontWeight.w400,
        color: colors.onSurface,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.4,
        fontWeight: FontWeight.w400,
        color: colors.onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: colors.onSurface,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
        color: colors.onSurface,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        height: 1.3,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: colors.onSurfaceVariant,
      ),
    );
  }
}
