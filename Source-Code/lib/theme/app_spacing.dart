import 'package:material_ui/material_ui.dart';

/// Spacing scale (4 pt grid) used for padding, margins and gaps.
abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;

  /// Default page padding: 20 horizontal, 16 vertical.
  static const EdgeInsets screen = EdgeInsets.symmetric(
    horizontal: xl,
    vertical: lg,
  );

  /// Horizontal-only page padding for lists.
  static const EdgeInsets screenHorizontal = EdgeInsets.symmetric(
    horizontal: xl,
  );

  /// Inner padding for cards and panels.
  static const EdgeInsets card = EdgeInsets.all(lg);

  /// Inner padding for roomier feature panels.
  static const EdgeInsets panel = EdgeInsets.all(xxl);

  /// Vertical rhythm between major sections.
  static const EdgeInsets sectionGap = EdgeInsets.only(top: xxl);

  /// Compact list tile padding.
  static const EdgeInsets listTile = EdgeInsets.symmetric(
    horizontal: lg,
    vertical: sm,
  );
}

/// Rounded-corner scale for cards, buttons, inputs and sheets.
abstract final class AppRadii {
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double pill = 999;

  static const BorderRadius borderXs = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius borderSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius borderMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius borderLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius borderXl = BorderRadius.all(Radius.circular(xl));

  /// Bottom-sheet corners (top-left and top-right rounded).
  static const BorderRadius sheet = BorderRadius.vertical(
    top: Radius.circular(xl),
  );

  /// Dialog and large modal corners.
  static const BorderRadius dialog = BorderRadius.all(Radius.circular(xl));
}
