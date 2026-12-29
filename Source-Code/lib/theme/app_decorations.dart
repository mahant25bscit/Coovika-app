import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';

/// Reusable heritage-flavoured decorations so cards, panels and badges look
/// the same everywhere in the app.
abstract final class AppDecorations {
  /// Soft, low-contrast shadow that keeps surfaces warm instead of grey.
  static List<BoxShadow> softShadow(ColorScheme colors) {
    final bool isDark = colors.brightness == Brightness.dark;
    return <BoxShadow>[
      BoxShadow(
        color: colors.shadow.withValues(alpha: isDark ? 0.35 : 0.08),
        blurRadius: 18,
        offset: const Offset(0, 6),
      ),
    ];
  }

  /// Standard surface card: rounded, hairline border and soft shadow.
  static BoxDecoration card({
    required ColorScheme colors,
    double radius = AppRadii.lg,
    Color? color,
    bool elevated = true,
  }) {
    return BoxDecoration(
      color: color ?? colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.55)),
      boxShadow: elevated ? softShadow(colors) : null,
    );
  }

  /// Flat panel for grouped content (settings groups, list containers).
  static BoxDecoration panel({
    required ColorScheme colors,
    double radius = AppRadii.md,
    Color? color,
  }) {
    return BoxDecoration(
      color: color ?? colors.surfaceContainer,
      borderRadius: BorderRadius.circular(radius),
    );
  }

  /// Heritage gradient banner: terracotta to turmeric in light mode,
  /// deep ember to warm ink in dark mode.
  static BoxDecoration heroGradient({
    required ColorScheme colors,
    double radius = AppRadii.xl,
  }) {
    final bool isDark = colors.brightness == Brightness.dark;
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? <Color>[colors.primaryContainer, colors.surfaceContainerHighest]
            : <Color>[colors.primary, colors.tertiary],
      ),
      borderRadius: BorderRadius.circular(radius),
      boxShadow: softShadow(colors),
    );
  }

  /// Text/icon colour that sits on top of [heroGradient].
  static Color onHero(ColorScheme colors) {
    return colors.brightness == Brightness.dark
        ? colors.onPrimaryContainer
        : colors.onPrimary;
  }

  /// Circular badge behind an icon (categories, empty states, avatars).
  static BoxDecoration iconBadge({
    required Color color,
    double radius = AppRadii.pill,
  }) {
    return BoxDecoration(color: color, shape: BoxShape.circle);
  }

  /// Decorative pill label (heritage tags, filters, metadata).
  static BoxDecoration pill({required Color color, Color? borderColor}) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(AppRadii.pill),
      border: borderColor == null ? null : Border.all(color: borderColor),
    );
  }
}
