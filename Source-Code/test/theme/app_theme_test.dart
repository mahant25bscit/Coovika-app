import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:coovika/theme/app_colors.dart';
import 'package:coovika/theme/app_decorations.dart';
import 'package:coovika/theme/app_spacing.dart';
import 'package:coovika/theme/app_theme.dart';
import 'package:coovika/theme/app_typography.dart';

void main() {
  group('AppColors', () {
    test('light scheme uses heritage terracotta and parchment', () {
      final ColorScheme scheme = AppColors.lightScheme;
      expect(scheme.brightness, Brightness.light);
      expect(scheme.primary, AppColors.terracotta);
      expect(scheme.secondary, AppColors.peacock);
      expect(scheme.surface, AppColors.parchment);
      expect(scheme.onSurface, AppColors.ink);
    });

    test('dark scheme uses warm embers on deep ink', () {
      final ColorScheme scheme = AppColors.darkScheme;
      expect(scheme.brightness, Brightness.dark);
      expect(scheme.surface, AppColors.night);
      expect(scheme.onSurface, AppColors.cream);
      expect(scheme.secondaryContainer, AppColors.peacockDeep);
    });
  });

  group('AppTypography', () {
    test('defines the full Material text scale with warm weights', () {
      final TextTheme text = AppTypography.textTheme(AppColors.lightScheme);
      expect(text.displayLarge?.fontSize, 48);
      expect(text.displayLarge?.fontWeight, FontWeight.w800);
      expect(text.headlineSmall?.fontWeight, FontWeight.w700);
      expect(text.titleLarge?.fontSize, 20);
      expect(text.bodyMedium?.fontSize, 14);
      expect(text.labelLarge?.fontWeight, FontWeight.w600);
      expect(text.bodySmall?.color, AppColors.inkMuted);
    });
  });

  group('AppSpacing and AppRadii', () {
    test('spacing scale is ordered', () {
      expect(AppSpacing.xs < AppSpacing.sm, isTrue);
      expect(AppSpacing.sm < AppSpacing.md, isTrue);
      expect(AppSpacing.md < AppSpacing.lg, isTrue);
      expect(AppSpacing.lg < AppSpacing.xl, isTrue);
      expect(AppSpacing.xxl < AppSpacing.xxxl, isTrue);
      expect(AppSpacing.screen.left, AppSpacing.xl);
    });

    test('radii scale is ordered and provides reusable borders', () {
      expect(AppRadii.xs < AppRadii.sm, isTrue);
      expect(AppRadii.sm < AppRadii.md, isTrue);
      expect(AppRadii.lg < AppRadii.xl, isTrue);
      expect(AppRadii.borderLg.topLeft.x, AppRadii.lg);
      expect(AppRadii.sheet.topLeft.x, AppRadii.xl);
      expect(AppRadii.sheet.bottomLeft.x, 0);
    });
  });

  group('AppDecorations', () {
    final ColorScheme colors = AppColors.lightScheme;

    test('card is rounded with a soft shadow and hairline border', () {
      final BoxDecoration decoration = AppDecorations.card(colors: colors);
      expect(decoration.borderRadius, BorderRadius.circular(AppRadii.lg));
      expect(decoration.boxShadow, isNotNull);
      expect(decoration.border, isNotNull);
    });

    test('hero gradient flips between light and dark palettes', () {
      final BoxDecoration light = AppDecorations.heroGradient(colors: colors);
      final BoxDecoration dark = AppDecorations.heroGradient(
        colors: AppColors.darkScheme,
      );
      final LinearGradient lightGradient = light.gradient! as LinearGradient;
      final LinearGradient darkGradient = dark.gradient! as LinearGradient;
      expect(lightGradient.colors.first, colors.primary);
      expect(lightGradient.colors.last, colors.tertiary);
      expect(darkGradient.colors.first, AppColors.darkScheme.primaryContainer);
      expect(AppDecorations.onHero(colors), colors.onPrimary);
      expect(
        AppDecorations.onHero(AppColors.darkScheme),
        AppColors.darkScheme.onPrimaryContainer,
      );
    });

    test('pill and icon badge use rounded shapes', () {
      final BoxDecoration pill = AppDecorations.pill(color: colors.primary);
      expect(pill.borderRadius, BorderRadius.circular(AppRadii.pill));
      expect(
        AppDecorations.iconBadge(color: colors.secondary).shape,
        BoxShape.circle,
      );
    });
  });

  group('AppTheme', () {
    test('builds Material 3 light and dark themes', () {
      final ThemeData light = AppTheme.light();
      final ThemeData dark = AppTheme.dark();
      expect(light.useMaterial3, isTrue);
      expect(dark.useMaterial3, isTrue);
      expect(light.brightness, Brightness.light);
      expect(dark.brightness, Brightness.dark);
      expect(light.colorScheme.primary, AppColors.terracotta);
      expect(dark.colorScheme.surface, AppColors.night);
      expect(light.textTheme.displayLarge, isNotNull);
      expect(dark.textTheme.bodyMedium, isNotNull);
    });

    test('configures Material 3 component themes', () {
      final ThemeData light = AppTheme.light();
      expect(light.appBarTheme.elevation, 0);
      expect(light.navigationBarTheme.height, 72);
      expect(light.cardTheme.shape, isA<RoundedRectangleBorder>());
      expect(light.chipTheme.shape, isA<StadiumBorder>());
      expect(light.filledButtonTheme.style?.minimumSize, isNotNull);
      expect(light.elevatedButtonTheme.style?.elevation, isNotNull);
      expect(light.outlinedButtonTheme.style?.side, isNotNull);
      expect(light.inputDecorationTheme.filled, isTrue);
      expect(light.dialogTheme.shape, isA<RoundedRectangleBorder>());
      expect(light.bottomSheetTheme.shape, isA<RoundedRectangleBorder>());
      expect(light.snackBarTheme.behavior, SnackBarBehavior.floating);
      expect(light.dividerTheme.thickness, 1);
    });
  });
}
