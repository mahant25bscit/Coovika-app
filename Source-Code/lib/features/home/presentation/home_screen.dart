import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../models/category.dart';
import '../../../services/service_locator.dart';
import '../../../shared/widgets/section_header.dart';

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
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: <Widget>[
          Text(
            AppConstants.tagline,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Categories'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: <Widget>[
              for (final FoodCategory category in categories)
                Chip(
                  avatar: Text(category.emoji),
                  label: Text(category.name),
                  backgroundColor: colors.surfaceContainerLow,
                  side: BorderSide(color: colors.outlineVariant),
                ),
            ],
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Featured recipes'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: <Widget>[
                  Icon(
                    Icons.restaurant_menu_rounded,
                    size: 40,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Fresh recipe picks are on the way',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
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
