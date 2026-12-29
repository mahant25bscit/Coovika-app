import 'package:material_ui/material_ui.dart';

import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../shared/widgets/app_shell.dart';

/// Shared route builders so every top-level navigation uses the same smooth
/// fade-through transition.
abstract final class AppRoutes {
  static const Duration transitionDuration = Duration(milliseconds: 420);

  static Route<T> fadeThrough<T>(
    Widget page, {
    Duration duration = transitionDuration,
  }) {
    return PageRouteBuilder<T>(
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      pageBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
      ) => page,
      transitionsBuilder:
          (
            BuildContext context,
            Animation<double> animation,
            Animation<double> secondaryAnimation,
            Widget child,
          ) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeOutCubic)),
              child: child,
            );
          },
    );
  }

  static Route<void> splash() => fadeThrough<void>(const SplashScreen());

  static Route<void> onboarding() =>
      fadeThrough<void>(const OnboardingScreen());

  static Route<void> shell() => fadeThrough<void>(const AppShell());
}
