import 'package:material_ui/material_ui.dart';

import '../../theme/app_spacing.dart';

/// Rounded image surface that degrades gracefully.
///
/// When [imageUrl] is missing, still loading, or fails, it shows a heritage
/// gradient placeholder with an [emoji] or [icon] instead of a broken image.
class AppImageContainer extends StatelessWidget {
  const AppImageContainer({
    super.key,
    this.imageUrl,
    this.emoji,
    this.icon,
    this.width,
    this.height,
    this.aspectRatio,
    this.borderRadius = AppRadii.borderLg,
    this.fit = BoxFit.cover,
    this.semanticLabel,
  });

  final String? imageUrl;
  final String? emoji;
  final IconData? icon;
  final double? width;
  final double? height;
  final double? aspectRatio;
  final BorderRadius borderRadius;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final String? trimmedUrl = imageUrl?.trim();
    final bool hasUrl = trimmedUrl != null && trimmedUrl.isNotEmpty;

    Widget child;
    if (hasUrl) {
      child = Image.network(
        trimmedUrl,
        width: width,
        height: height,
        fit: fit,
        semanticLabel: semanticLabel,
        loadingBuilder:
            (BuildContext context, Widget child, ImageChunkEvent? progress) {
              if (progress == null) {
                return child;
              }
              return _ImagePlaceholder(
                emoji: emoji,
                icon: icon,
                width: width,
                height: height,
              );
            },
        errorBuilder:
            (BuildContext context, Object error, StackTrace? stackTrace) {
              return _ImagePlaceholder(
                emoji: emoji,
                icon: icon,
                width: width,
                height: height,
              );
            },
      );
    } else {
      child = _ImagePlaceholder(
        emoji: emoji,
        icon: icon,
        width: width,
        height: height,
        semanticLabel: semanticLabel,
      );
    }

    if (aspectRatio != null && width == null && height == null) {
      child = AspectRatio(aspectRatio: aspectRatio!, child: child);
    }

    return ClipRRect(borderRadius: borderRadius, child: child);
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({
    this.emoji,
    this.icon,
    this.width,
    this.height,
    this.semanticLabel,
  });

  final String? emoji;
  final IconData? icon;
  final double? width;
  final double? height;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Semantics(
      label: semanticLabel,
      image: true,
      child: Container(
        width: width ?? double.infinity,
        height: height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[colors.primaryContainer, colors.secondaryContainer],
          ),
        ),
        alignment: Alignment.center,
        child: emoji != null
            ? Text(emoji!, style: const TextStyle(fontSize: 40))
            : Icon(
                icon ?? Icons.restaurant_rounded,
                size: 36,
                color: colors.onPrimaryContainer,
              ),
      ),
    );
  }
}
