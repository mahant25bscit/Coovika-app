import 'package:material_ui/material_ui.dart';

/// Heritage-inspired colour tokens for Coovika.
///
/// The palette borrows from Indian kitchens, spice markets and hand-painted
/// havelis: burnt terracotta clay, turmeric marigold, peacock teal and warm
/// parchment paper. Every colour role in the Material 3 [ColorScheme] is
/// mapped from these tokens so light and dark themes stay consistent.
abstract final class AppColors {
  // Brand / heritage tokens.
  static const Color terracotta = Color(0xFFB4472A);
  static const Color terracottaDeep = Color(0xFF7E2E16);
  static const Color terracottaSoft = Color(0xFFFFDCCF);

  static const Color marigold = Color(0xFFE0A100);
  static const Color marigoldDeep = Color(0xFF835500);
  static const Color marigoldSoft = Color(0xFFFFDEA8);

  static const Color peacock = Color(0xFF1C6F6B);
  static const Color peacockDeep = Color(0xFF004F4C);
  static const Color peacockSoft = Color(0xFFB3ECE7);

  static const Color indigo = Color(0xFF2B3A67);

  // Neutral heritage tokens.
  static const Color parchment = Color(0xFFFFF8F1);
  static const Color ink = Color(0xFF261A15);
  static const Color inkMuted = Color(0xFF5A4A43);
  static const Color sand = Color(0xFFF7ECE2);
  static const Color night = Color(0xFF1A120F);
  static const Color nightSoft = Color(0xFF271D19);
  static const Color cream = Color(0xFFF0E0D8);

  // Feedback tokens.
  static const Color errorLight = Color(0xFFB3261E);
  static const Color errorDark = Color(0xFFFFB4AB);

  // Dietary markers (Indian vegetarian / non-vegetarian convention).
  static const Color vegGreen = Color(0xFF2E7D32);
  static const Color nonVegRed = Color(0xFFB3261E);

  /// Material 3 colour scheme for daytime (parchment + terracotta).
  static ColorScheme get lightScheme => ColorScheme.fromSeed(
    seedColor: terracotta,
    brightness: Brightness.light,
    primary: terracotta,
    onPrimary: Colors.white,
    primaryContainer: terracottaSoft,
    onPrimaryContainer: const Color(0xFF3B0E03),
    secondary: peacock,
    onSecondary: Colors.white,
    secondaryContainer: peacockSoft,
    onSecondaryContainer: const Color(0xFF00201F),
    tertiary: marigoldDeep,
    onTertiary: Colors.white,
    tertiaryContainer: marigoldSoft,
    onTertiaryContainer: const Color(0xFF301F00),
    error: errorLight,
    onError: Colors.white,
    errorContainer: const Color(0xFFFFDAD6),
    onErrorContainer: const Color(0xFF410002),
    surface: parchment,
    onSurface: ink,
    onSurfaceVariant: inkMuted,
    surfaceDim: const Color(0xFFE6D7CC),
    surfaceBright: parchment,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: const Color(0xFFFCF2E9),
    surfaceContainer: sand,
    surfaceContainerHigh: const Color(0xFFF1E6DC),
    surfaceContainerHighest: const Color(0xFFEBE0D6),
    outline: const Color(0xFF887269),
    outlineVariant: const Color(0xFFDAC2B8),
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: const Color(0xFF3B2F2A),
    onInverseSurface: const Color(0xFFFFF1EA),
    inversePrimary: const Color(0xFFFFB59E),
    surfaceTint: terracotta,
  );

  /// Material 3 colour scheme for night (deep ink + warm embers).
  static ColorScheme get darkScheme => ColorScheme.fromSeed(
    seedColor: terracotta,
    brightness: Brightness.dark,
    primary: const Color(0xFFFFB59E),
    onPrimary: const Color(0xFF5D1900),
    primaryContainer: const Color(0xFF8A2E0E),
    onPrimaryContainer: terracottaSoft,
    secondary: const Color(0xFF96D5D0),
    onSecondary: const Color(0xFF003735),
    secondaryContainer: peacockDeep,
    onSecondaryContainer: peacockSoft,
    tertiary: const Color(0xFFF5BF48),
    onTertiary: const Color(0xFF422C00),
    tertiaryContainer: const Color(0xFF604100),
    onTertiaryContainer: marigoldSoft,
    error: errorDark,
    onError: const Color(0xFF690005),
    errorContainer: const Color(0xFF93000A),
    onErrorContainer: const Color(0xFFFFDAD6),
    surface: night,
    onSurface: cream,
    onSurfaceVariant: const Color(0xFFD5C2BA),
    surfaceDim: night,
    surfaceBright: const Color(0xFF423631),
    surfaceContainerLowest: const Color(0xFF140D0A),
    surfaceContainerLow: const Color(0xFF221915),
    surfaceContainer: nightSoft,
    surfaceContainerHigh: const Color(0xFF322722),
    surfaceContainerHighest: const Color(0xFF3D312C),
    outline: const Color(0xFFA08D86),
    outlineVariant: const Color(0xFF53433E),
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: cream,
    onInverseSurface: const Color(0xFF3B2F2A),
    inversePrimary: terracotta,
    surfaceTint: const Color(0xFFFFB59E),
  );
}
