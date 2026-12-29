import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:coovika/app.dart';
import 'package:coovika/features/onboarding/presentation/onboarding_screen.dart';
import 'package:coovika/features/splash/presentation/splash_screen.dart';
import 'package:coovika/services/onboarding_store.dart';
import 'package:coovika/services/service_locator.dart';
import 'package:coovika/shared/widgets/app_shell.dart';

void main() {
  late InMemoryOnboardingStore store;

  setUp(() {
    store = InMemoryOnboardingStore();
    ServiceLocator.instance.registerOnboardingStore(store);
  });

  tearDown(() {
    ServiceLocator.instance.reset();
  });

  Future<void> passSplash(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();
  }

  testWidgets('first launch shows the splash then opens onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CoovikaApp());

    // Splash is on screen with branding.
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Coovika'), findsOneWidget);
    expect(find.text('Recipes rooted in heritage'), findsOneWidget);
    expect(find.byType(OnboardingScreen), findsNothing);

    // Still on splash halfway through the display duration.
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.byType(OnboardingScreen), findsNothing);

    // After the remaining time the onboarding fades in.
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(
      find.text('Recipes passed down through generations'),
      findsOneWidget,
    );
    expect(store.completed, isFalse);
  });

  testWidgets('returning users skip onboarding and land on the shell', (
    WidgetTester tester,
  ) async {
    store.completed = true;

    await tester.pumpWidget(const CoovikaApp());
    await passSplash(tester);

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(store.completed, isTrue);
  });

  testWidgets('onboarding pages advance to Get started and complete', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CoovikaApp());
    await passSplash(tester);

    expect(find.text('Next'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Taste the culture behind every recipe'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Cook, save and share your favourites'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Next'), findsNothing);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(store.completed, isTrue);
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
  });

  testWidgets('Skip completes onboarding immediately from the first page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CoovikaApp());
    await passSplash(tester);

    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(store.completed, isTrue);
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.byType(AppShell), findsOneWidget);
  });

  group('SharedPreferencesOnboardingStore', () {
    test('persists completion across store instances', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      const SharedPreferencesOnboardingStore first =
          SharedPreferencesOnboardingStore();

      expect(await first.isOnboardingComplete(), isFalse);
      await first.markOnboardingComplete();
      expect(await first.isOnboardingComplete(), isTrue);

      const SharedPreferencesOnboardingStore second =
          SharedPreferencesOnboardingStore();
      expect(await second.isOnboardingComplete(), isTrue);
    });
  });
}
