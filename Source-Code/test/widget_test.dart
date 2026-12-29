import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:coovika/shared/widgets/app_shell.dart';
import 'package:coovika/theme/app_theme.dart';

Finder _navLabel(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

int _selectedIndex(WidgetTester tester) {
  return tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;
}

Finder _navIcon(IconData icon) => find.descendant(
  of: find.byType(NavigationBar),
  matching: find.byIcon(icon),
);

/// Current animated opacity of the tab that contains [anchorText].
double _tabOpacity(WidgetTester tester, String anchorText) {
  final Finder fade = find
      .ancestor(
        of: find.text(anchorText),
        matching: find.byType(FadeTransition),
      )
      .first;
  return tester.widget<FadeTransition>(fade).opacity.value;
}

Future<void> _pumpShell(
  WidgetTester tester, {
  AppTab initialTab = AppTab.home,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: AppShell(initialTab: initialTab),
    ),
  );
}

void main() {
  testWidgets('app shell shows home tab, all destinations and selected state', (
    WidgetTester tester,
  ) async {
    await _pumpShell(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(_selectedIndex(tester), 0);
    expect(_navLabel('Home'), findsOneWidget);
    expect(_navLabel('Explore'), findsOneWidget);
    expect(_navLabel('Saved'), findsOneWidget);
    expect(_navLabel('Profile'), findsOneWidget);

    // Home content is visible, other tabs are hidden.
    expect(_tabOpacity(tester, 'Categories'), 1);
    expect(_tabOpacity(tester, 'Explore recipes'), 0);
    expect(_tabOpacity(tester, 'No saved recipes yet'), 0);
    expect(_tabOpacity(tester, 'Your kitchen profile'), 0);

    // Selected destination uses the filled icon, others use outlined icons.
    expect(_navIcon(Icons.home_rounded), findsOneWidget);
    expect(_navIcon(Icons.explore_outlined), findsOneWidget);
    expect(_navIcon(Icons.bookmark_border_rounded), findsOneWidget);
    expect(_navIcon(Icons.person_outline_rounded), findsOneWidget);
    expect(_navIcon(Icons.home_outlined), findsNothing);
  });

  testWidgets('bottom navigation switches tabs and updates selected states', (
    WidgetTester tester,
  ) async {
    await _pumpShell(tester);

    await tester.tap(_navLabel('Explore'));
    await tester.pumpAndSettle();
    expect(_selectedIndex(tester), 1);
    expect(_tabOpacity(tester, 'Explore recipes'), 1);
    expect(_tabOpacity(tester, 'Categories'), 0);
    expect(_navIcon(Icons.explore_rounded), findsOneWidget);

    await tester.tap(_navLabel('Saved'));
    await tester.pumpAndSettle();
    expect(_selectedIndex(tester), 2);
    expect(_tabOpacity(tester, 'No saved recipes yet'), 1);
    expect(_navIcon(Icons.bookmark_rounded), findsOneWidget);

    await tester.tap(_navLabel('Profile'));
    await tester.pumpAndSettle();
    expect(_selectedIndex(tester), 3);
    expect(_tabOpacity(tester, 'Your kitchen profile'), 1);
    expect(_navIcon(Icons.person_rounded), findsOneWidget);

    await tester.tap(_navLabel('Home'));
    await tester.pumpAndSettle();
    expect(_selectedIndex(tester), 0);
    expect(_tabOpacity(tester, 'Categories'), 1);
  });

  testWidgets('tab transitions animate before settling', (
    WidgetTester tester,
  ) async {
    await _pumpShell(tester);

    final Iterable<AnimatedSlide> slides = tester.widgetList<AnimatedSlide>(
      find.byType(AnimatedSlide),
    );
    expect(slides.length, 4);
    expect(
      slides.every((AnimatedSlide s) => s.duration.inMilliseconds > 0),
      isTrue,
    );

    await tester.tap(_navLabel('Explore'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));

    // Mid-transition the incoming tab is partially faded in.
    final double midOpacity = _tabOpacity(tester, 'Explore recipes');
    expect(midOpacity, greaterThan(0));
    expect(midOpacity, lessThan(1));

    await tester.pumpAndSettle();
    expect(_tabOpacity(tester, 'Explore recipes'), 1);
  });

  testWidgets('system back returns to Home from another tab', (
    WidgetTester tester,
  ) async {
    await _pumpShell(tester);

    await tester.tap(_navLabel('Saved'));
    await tester.pumpAndSettle();
    expect(_selectedIndex(tester), 2);

    PopScope<Object?> popScope() =>
        tester.widget<PopScope<Object?>>(find.byType(PopScope<Object?>));
    expect(popScope().canPop, isFalse);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(_selectedIndex(tester), 0);
    expect(_tabOpacity(tester, 'Categories'), 1);
    expect(popScope().canPop, isTrue);
  });

  testWidgets('shell can start on a specific tab', (WidgetTester tester) async {
    await _pumpShell(tester, initialTab: AppTab.profile);

    expect(_selectedIndex(tester), 3);
    expect(_tabOpacity(tester, 'Your kitchen profile'), 1);
    expect(_tabOpacity(tester, 'Categories'), 0);
  });
}
