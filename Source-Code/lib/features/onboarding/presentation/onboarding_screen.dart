import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/navigation/app_routes.dart';
import '../../../services/service_locator.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../theme/app_decorations.dart';
import '../../../theme/app_spacing.dart';

/// First-launch onboarding introducing traditional recipes and India's food
/// heritage. Completion is persisted through the onboarding store so it is
/// shown only once.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.emoji,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.tag,
  });

  final String emoji;
  final String eyebrow;
  final String title;
  final String description;
  final String tag;
}

const List<_OnboardingPageData> _pages = <_OnboardingPageData>[
  _OnboardingPageData(
    emoji: '🍛',
    eyebrow: 'Living heritage',
    title: 'Recipes passed down through generations',
    description: 'From crispy dosas to slow-cooked biryanis, explore dishes that have graced Indian kitchens for centuries.',
    tag: 'Time-honoured recipes',
  ),
  _OnboardingPageData(
    emoji: '🪔',
    eyebrow: 'Every dish has a story',
    title: 'Taste the culture behind every recipe',
    description: 'Discover the festivals, regions and traditions that shaped the food you love, one dish at a time.',
    tag: 'Culture on a plate',
  ),
  _OnboardingPageData(
    emoji: '📖',
    eyebrow: 'Keep the tradition alive',
    title: 'Cook, save and share your favourites',
    description: 'Collect family recipes, plan meals and carry our culinary heritage into your own kitchen.',
    tag: 'Your kitchen journal',
  ),
];

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isFinishing = false;

  bool get _isLastPage => _currentPage == _pages.length - 1;

  Future<void> _next() async {
    if (_isLastPage) {
      await _finish();
      return;
    }
    await _pageController.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    if (_isFinishing) {
      return;
    }
    setState(() => _isFinishing = true);
    try {
      await ServiceLocator.instance.onboardingStore.markOnboardingComplete();
    } catch (_) {
      // Never trap the user on onboarding if local storage is unavailable.
    }
    if (!mounted) {
      return;
    }
    Navigator.of(context).pushReplacement(AppRoutes.shell());
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.soup_kitchen_rounded,
                    size: 22,
                    color: colors.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      AppConstants.appName,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _isFinishing ? null : _finish,
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (int index) =>
                    setState(() => _currentPage = index),
                itemBuilder: (BuildContext context, int index) =>
                    _OnboardingPageView(page: _pages[index]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xxl,
                AppSpacing.sm,
                AppSpacing.xxl,
                AppSpacing.xxl,
              ),
              child: Column(
                children: <Widget>[
                  _PageDots(count: _pages.length, currentPage: _currentPage),
                  const SizedBox(height: AppSpacing.xxl),
                  AppButton(
                    label: _isLastPage ? 'Get started' : 'Next',
                    trailingIcon: Icons.arrow_forward_rounded,
                    isExpanded: true,
                    isLoading: _isFinishing,
                    onPressed: _next,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({required this.page});

  final _OnboardingPageData page;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;
    final Color onHero = AppDecorations.onHero(colors);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1.15,
                child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: AppDecorations.heroGradient(colors: colors),
                      ),
                    ),
                    Container(
                      width: 176,
                      height: 176,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.surface.withValues(alpha: 0.14),
                        border: Border.all(
                          color: onHero.withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                      ),
                    ),
                    Text(page.emoji, style: const TextStyle(fontSize: 92)),
                    Positioned(
                      top: AppSpacing.lg,
                      right: AppSpacing.xl,
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        size: 26,
                        color: onHero.withValues(alpha: 0.85),
                      ),
                    ),
                    Positioned(
                      bottom: AppSpacing.lg,
                      left: AppSpacing.lg,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: AppDecorations.pill(
                          color: colors.surface.withValues(alpha: 0.2),
                          borderColor: onHero.withValues(alpha: 0.3),
                        ),
                        child: Text(
                          page.tag,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: onHero,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          Text(
            page.eyebrow.toUpperCase(),
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.primary,
              letterSpacing: 1.3,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            page.description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.currentPage});

  final int count;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int index = 0; index < count; index++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            width: index == currentPage ? 28 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: index == currentPage
                  ? colors.primary
                  : colors.outlineVariant,
              borderRadius: BorderRadius.circular(AppRadii.pill),
            ),
          ),
      ],
    );
  }
}
