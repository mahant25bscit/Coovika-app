import 'package:material_ui/material_ui.dart';

import '../../models/category.dart';
import '../../theme/app_spacing.dart';

/// Selectable food-category chip with the category emoji as its avatar.
///
/// Leave [onSelected] null for a read-only display chip.
class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.category,
    this.selected = false,
    this.onSelected,
    this.showEmoji = true,
  });

  final FoodCategory category;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final bool showEmoji;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return ChoiceChip(
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      selectedColor: colors.secondaryContainer,
      backgroundColor: colors.surfaceContainerLow,
      side: BorderSide(
        color: selected ? colors.secondary : colors.outlineVariant,
      ),
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xs,
      ),
      avatar: showEmoji
          ? Text(category.emoji, style: const TextStyle(fontSize: 16))
          : null,
      label: Text(category.name),
      labelStyle: theme.textTheme.labelLarge?.copyWith(
        color: selected ? colors.onSecondaryContainer : colors.onSurface,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }
}
