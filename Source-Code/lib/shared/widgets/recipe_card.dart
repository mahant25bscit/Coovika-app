import 'package:material_ui/material_ui.dart';

import '../../models/category.dart';
import '../../models/recipe.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_decorations.dart';
import '../../theme/app_spacing.dart';
import 'app_image_container.dart';

/// Recipe preview card used in grids, carousels and lists.
///
/// The default constructor renders a vertical card for carousels and grids;
/// [RecipeCard.horizontal] renders a compact row for lists.
class RecipeCard extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe,
    this.category,
    this.imageUrl,
    this.onTap,
    this.isFavorite = false,
    this.onFavoriteToggle,
    this.width = 240,
  }) : _horizontal = false;

  const RecipeCard.horizontal({
    super.key,
    required this.recipe,
    this.category,
    this.imageUrl,
    this.onTap,
    this.isFavorite = false,
    this.onFavoriteToggle,
  }) : width = null,
       _horizontal = true;

  final Recipe recipe;
  final FoodCategory? category;
  final String? imageUrl;
  final VoidCallback? onTap;
  final bool isFavorite;
  final ValueChanged<bool>? onFavoriteToggle;
  final double? width;

  final bool _horizontal;

  @override
  Widget build(BuildContext context) {
    return _horizontal ? _buildHorizontal(context) : _buildVertical(context);
  }

  Widget _buildVertical(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return SizedBox(
      width: width,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Stack(
                children: <Widget>[
                  AppImageContainer(
                    imageUrl: imageUrl,
                    emoji: category?.emoji ?? '🍽️',
                    width: double.infinity,
                    height: 132,
                    borderRadius: BorderRadius.zero,
                    semanticLabel: recipe.title,
                  ),
                  if (category != null)
                    Positioned(
                      top: AppSpacing.sm,
                      left: AppSpacing.sm,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xxs,
                        ),
                        decoration: AppDecorations.pill(
                          color: colors.surface.withValues(alpha: 0.92),
                        ),
                        child: Text(
                          '${category!.emoji} ${category!.name}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  if (onFavoriteToggle != null)
                    Positioned(
                      top: AppSpacing.xs,
                      right: AppSpacing.xs,
                      child: _FavoriteButton(
                        isFavorite: isFavorite,
                        onPressed: () => onFavoriteToggle!(!isFavorite),
                      ),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      recipe.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _MetaRow(recipe: recipe),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontal(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AppImageContainer(
                imageUrl: imageUrl,
                emoji: category?.emoji ?? '🍽️',
                width: 92,
                height: 92,
                borderRadius: AppRadii.borderMd,
                semanticLabel: recipe.title,
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      recipe.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _MetaRow(recipe: recipe),
                  ],
                ),
              ),
              if (onFavoriteToggle != null)
                Padding(
                  padding: const EdgeInsets.only(left: AppSpacing.xs),
                  child: _FavoriteButton(
                    isFavorite: isFavorite,
                    onPressed: () => onFavoriteToggle!(!isFavorite),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final TextStyle? metaStyle = theme.textTheme.labelMedium?.copyWith(
      color: colors.onSurfaceVariant,
      fontWeight: FontWeight.w500,
    );

    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.xs,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        _VegBadge(isVegetarian: recipe.isVegetarian),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.schedule_rounded,
              size: 16,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text('${recipe.totalMinutes} min', style: metaStyle),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.local_fire_department_outlined,
              size: 16,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.xxs),
            Text('${recipe.calories} kcal', style: metaStyle),
          ],
        ),
      ],
    );
  }
}

class _VegBadge extends StatelessWidget {
  const _VegBadge({required this.isVegetarian});

  final bool isVegetarian;

  @override
  Widget build(BuildContext context) {
    final Color color = isVegetarian ? AppColors.vegGreen : AppColors.nonVegRed;

    return Tooltip(
      message: isVegetarian ? 'Vegetarian' : 'Non-vegetarian',
      child: Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 1.5),
          borderRadius: BorderRadius.circular(3),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.isFavorite, required this.onPressed});

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onPressed,
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      icon: Icon(
        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        size: 20,
      ),
      style: IconButton.styleFrom(
        backgroundColor: colors.surface.withValues(alpha: 0.92),
        foregroundColor: isFavorite ? colors.primary : colors.onSurfaceVariant,
        minimumSize: const Size(36, 36),
        padding: const EdgeInsets.all(6),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const CircleBorder(),
      ),
    );
  }
}
