import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../models/category.dart';
import '../../../services/service_locator.dart';
import '../../../shared/widgets/category_chip.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../theme/app_decorations.dart';
import '../../../theme/app_spacing.dart';

/// First tab of the application shell: a warm welcome and category shortcuts.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final List<FoodCategory> categories = ServiceLocator
        .instance
        .recipeRepository
        .getCategories();

    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: ListView(
        padding: AppSpacing.screen,
        children: <Widget>[
          DecoratedBox(
            decoration: AppDecorations.heroGradient(colors: colors),
            child: Padding(
              padding: AppSpacing.panel,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Heritage kitchen',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppDecorations.onHero(colors)
                          .withValues(alpha: 0.85),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    AppConstants.tagline,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: AppDecorations.onHero(colors),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          const SectionHeader(title: 'Categories'),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: <Widget>[
              for (final FoodCategory category in categories)
                CategoryChip(category: category),
            ],
          ),
          const SizedBox(height: AppSpacing.xxl),
          const SectionHeader(title: 'Featured recipes'),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: AppSpacing.panel,
              child: Column(
                children: <Widget>[
                  Icon(
                    Icons.restaurant_menu_rounded,
                    size: 40,
                    color: colors.primary,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Fresh recipe picks are on the way',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Hand-picked dishes from every category will appear here.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
