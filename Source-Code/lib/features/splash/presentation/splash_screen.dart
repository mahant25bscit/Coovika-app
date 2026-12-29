import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/navigation/app_routes.dart';
import '../../../services/service_locator.dart';
import '../../../theme/app_decorations.dart';
import '../../../theme/app_spacing.dart';

/// Branded splash screen shown while the app decides whether to open the
/// first-launch onboarding or go straight to the main shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.displayDuration = const Duration(milliseconds: 1600),
  });

  /// Minimum time the splash stays on screen before navigating away.
  final Duration displayDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _introController;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..forward();
    _timer = Timer(widget.displayDuration, _navigateNext);
  }

  Future<void> _navigateNext() async {
    final bool seen = await ServiceLocator.instance.onboardingStore
        .isOnboardingComplete();
    if (!mounted) {
      return;
    }
    Navigator.of(context)
        .pushReplacement(seen ? AppRoutes.shell() : AppRoutes.onboarding());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final Color onHero = AppDecorations.onHero(colors);
    final Animation<double> fade = CurvedAnimation(
      parent: _introController,
      curve: Curves.easeOut,
    );
    final Animation<double> scale = Tween<double>(begin: 0.86, end: 1).animate(
      CurvedAnimation(parent: _introController, curve: Curves.easeOutBack),
    );

    return Scaffold(
      body: DecoratedBox(
        decoration: AppDecorations.heroGradient(colors: colors, radius: 0),
        child: SafeArea(
          child: Padding(
            padding: AppSpacing.screen,
            child: Column(
              children: <Widget>[
                const Spacer(flex: 3),
                FadeTransition(
                  opacity: fade,
                  child: ScaleTransition(
                    scale: scale,
                    child: _SplashLogo(colors: colors),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                FadeTransition(
                  opacity: fade,
                  child: Text(
                    AppConstants.appName,
                    style: theme.textTheme.displayMedium?.copyWith(
                      color: onHero,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                FadeTransition(
                  opacity: fade,
                  child: Text(
                    'Recipes rooted in heritage',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: onHero.withValues(alpha: 0.9),
                    ),
                  ),
                ),
                const Spacer(flex: 4),
                SizedBox(
                  width: 140,
                  height: 4,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration: widget.displayDuration,
                      curve: Curves.easeInOut,
                      builder:
                          (BuildContext context, double value, Widget? child) {
                            return LinearProgressIndicator(
                              value: value,
                              backgroundColor: onHero.withValues(alpha: 0.22),
                              color: onHero,
                              minHeight: 4,
                            );
                          },
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'From our kitchens to yours',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: onHero.withValues(alpha: 0.8),
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SplashLogo extends StatelessWidget {
  const _SplashLogo({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 116,
      height: 116,
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.96),
        shape: BoxShape.circle,
        boxShadow: AppDecorations.softShadow(colors),
        border: Border.all(
          color: colors.primary.withValues(alpha: 0.18),
          width: 3,
        ),
      ),
      child: Icon(Icons.soup_kitchen_rounded, size: 58, color: colors.primary),
    );
  }
}
