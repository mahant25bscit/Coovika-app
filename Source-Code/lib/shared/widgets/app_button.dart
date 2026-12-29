import 'package:material_ui/material_ui.dart';

import '../../theme/app_spacing.dart';

/// Visual style variants for [AppButton].
enum AppButtonVariant { filled, tonal, outlined, text }

/// Size presets for [AppButton].
enum AppButtonSize { small, medium, large }

/// Primary action button used across Coovika.
///
/// Supports four Material 3 variants, three sizes, leading/trailing icons,
/// a loading spinner that disables taps, and full-width expansion.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.variant = AppButtonVariant.filled,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.isExpanded = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool isLoading;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    final double height = switch (size) {
      AppButtonSize.small => 40,
      AppButtonSize.medium => 48,
      AppButtonSize.large => 56,
    };
    final double iconSize = switch (size) {
      AppButtonSize.small => 16,
      AppButtonSize.medium => 18,
      AppButtonSize.large => 20,
    };
    final EdgeInsets padding = switch (size) {
      AppButtonSize.small => const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),
      AppButtonSize.medium => const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
      ),
      AppButtonSize.large => const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
      ),
    };

    final bool enabled = onPressed != null && !isLoading;
    final Color disabledForeground = colors.onSurface.withValues(alpha: 0.38);
    final Color foreground = switch (variant) {
      AppButtonVariant.filled =>
        enabled || isLoading ? colors.onPrimary : disabledForeground,
      AppButtonVariant.tonal =>
        enabled || isLoading ? colors.onSecondaryContainer : disabledForeground,
      AppButtonVariant.outlined ||
      AppButtonVariant.text => enabled ? colors.primary : disabledForeground,
    };
    final TextStyle? textStyle =
        (size == AppButtonSize.small
                ? theme.textTheme.labelMedium
                : theme.textTheme.labelLarge)
            ?.copyWith(fontWeight: FontWeight.w600, color: foreground);

    final Widget content = Row(
      mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (isLoading)
          SizedBox(
            width: iconSize,
            height: iconSize,
            child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
          )
        else if (icon != null)
          Icon(icon, size: iconSize, color: foreground),
        if (isLoading || icon != null) const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
        if (trailingIcon != null && !isLoading) ...<Widget>[
          const SizedBox(width: AppSpacing.xs),
          Icon(trailingIcon, size: iconSize, color: foreground),
        ],
      ],
    );

    final Size minimumSize = Size(0, height);
    const RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: AppRadii.borderSm,
    );

    final Widget button = switch (variant) {
      AppButtonVariant.filled => FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: isLoading
              ? colors.primary.withValues(alpha: 0.6)
              : colors.onSurface.withValues(alpha: 0.12),
          disabledForegroundColor: isLoading
              ? colors.onPrimary
              : disabledForeground,
          minimumSize: minimumSize,
          padding: padding,
          shape: shape,
          textStyle: textStyle,
          elevation: 0,
        ),
        child: content,
      ),
      AppButtonVariant.tonal => FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: colors.secondaryContainer,
          foregroundColor: colors.onSecondaryContainer,
          disabledBackgroundColor: isLoading
              ? colors.secondaryContainer.withValues(alpha: 0.6)
              : colors.onSurface.withValues(alpha: 0.12),
          disabledForegroundColor: isLoading
              ? colors.onSecondaryContainer
              : disabledForeground,
          minimumSize: minimumSize,
          padding: padding,
          shape: shape,
          textStyle: textStyle,
          elevation: 0,
        ),
        child: content,
      ),
      AppButtonVariant.outlined => OutlinedButton(
        onPressed: enabled ? onPressed : null,
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          disabledForegroundColor: disabledForeground,
          side: BorderSide(
            color: enabled ? colors.outline : colors.outlineVariant,
          ),
          minimumSize: minimumSize,
          padding: padding,
          shape: shape,
          textStyle: textStyle,
        ),
        child: content,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: enabled ? onPressed : null,
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          disabledForegroundColor: disabledForeground,
          minimumSize: minimumSize,
          padding: padding,
          shape: shape,
          textStyle: textStyle,
        ),
        child: content,
      ),
    };

    return isExpanded
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}
