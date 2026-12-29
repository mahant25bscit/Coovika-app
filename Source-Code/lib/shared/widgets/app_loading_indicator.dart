import 'package:material_ui/material_ui.dart';

import '../../theme/app_spacing.dart';

/// Centered progress spinner with an optional message.
///
/// Set [centered] to false to embed the spinner inline in a column or card.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.label,
    this.size = 36,
    this.color,
    this.centered = true,
  });

  final String? label;
  final double size;
  final Color? color;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    final Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            color: color ?? colors.primary,
          ),
        ),
        if (label != null) ...<Widget>[
          const SizedBox(height: AppSpacing.md),
          Text(
            label!,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );

    if (!centered) {
      return content;
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: content,
      ),
    );
  }
}
