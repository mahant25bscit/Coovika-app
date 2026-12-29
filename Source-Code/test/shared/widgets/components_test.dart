import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:coovika/data/local/seed_data.dart';
import 'package:coovika/models/category.dart';
import 'package:coovika/models/recipe.dart';
import 'package:coovika/shared/widgets/widgets.dart';
import 'package:coovika/theme/app_theme.dart';

Widget _wrap(Widget child, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme ?? AppTheme.light(),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  final FoodCategory category = SeedData.categories.first;
  final Recipe recipe = SeedData.recipes.first;

  group('AppButton', () {
    testWidgets('renders its label and handles taps', (
      WidgetTester tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrap(AppButton(label: 'Save recipe', onPressed: () => tapped = true)),
      );

      expect(find.text('Save recipe'), findsOneWidget);
      await tester.tap(find.text('Save recipe'));
      expect(tapped, isTrue);
    });

    testWidgets('supports all four variants', (WidgetTester tester) async {
      await tester.pumpWidget(
        _wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              AppButton(label: 'Filled', onPressed: () {}),
              AppButton(
                label: 'Tonal',
                variant: AppButtonVariant.tonal,
                onPressed: () {},
              ),
              AppButton(
                label: 'Outlined',
                variant: AppButtonVariant.outlined,
                onPressed: () {},
              ),
              AppButton(
                label: 'Text',
                variant: AppButtonVariant.text,
                onPressed: () {},
              ),
            ],
          ),
        ),
      );

      expect(find.byType(FilledButton), findsNWidgets(2));
      expect(find.byType(OutlinedButton), findsOneWidget);
      expect(find.byType(TextButton), findsOneWidget);
      expect(find.text('Outlined'), findsOneWidget);
    });

    testWidgets('is disabled when onPressed is null', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_wrap(const AppButton(label: 'Disabled')));

      final FilledButton button = tester.widget<FilledButton>(
        find.byType(FilledButton),
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('shows a spinner and blocks taps while loading', (
      WidgetTester tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrap(
          AppButton(
            label: 'Saving',
            isLoading: true,
            onPressed: () => tapped = true,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Saving'), findsOneWidget);

      await tester.tap(find.text('Saving'));
      expect(tapped, isFalse);
    });

    testWidgets('renders leading and trailing icons', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          AppButton(
            label: 'Continue',
            icon: Icons.add_rounded,
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: () {},
          ),
        ),
      );

      expect(find.byIcon(Icons.add_rounded), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);
    });
  });

  group('CategoryChip', () {
    testWidgets('shows the category name and emoji', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_wrap(CategoryChip(category: category)));

      expect(find.text(category.name), findsOneWidget);
      expect(find.text(category.emoji), findsOneWidget);
    });

    testWidgets('reports selection changes', (WidgetTester tester) async {
      bool? selected;
      await tester.pumpWidget(
        _wrap(
          CategoryChip(
            category: category,
            selected: false,
            onSelected: (bool value) => selected = value,
          ),
        ),
      );

      await tester.tap(find.byType(ChoiceChip));
      expect(selected, isTrue);
    });

    testWidgets('can hide the emoji avatar', (WidgetTester tester) async {
      await tester.pumpWidget(
        _wrap(CategoryChip(category: category, showEmoji: false)),
      );

      expect(find.text(category.name), findsOneWidget);
      expect(find.text(category.emoji), findsNothing);
    });
  });

  group('SectionHeader', () {
    testWidgets('renders title, subtitle and trailing action', (
      WidgetTester tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrap(
          SectionHeader(
            title: 'Featured recipes',
            subtitle: 'Hand-picked for tonight',
            actionLabel: 'See all',
            actionIcon: Icons.arrow_forward_rounded,
            onAction: () => tapped = true,
          ),
        ),
      );

      expect(find.text('Featured recipes'), findsOneWidget);
      expect(find.text('Hand-picked for tonight'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward_rounded), findsOneWidget);

      await tester.tap(find.text('See all'));
      expect(tapped, isTrue);
    });

    testWidgets('hides the action when no callback is given', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const SectionHeader(title: 'Categories', actionLabel: 'See all')),
      );

      expect(find.text('Categories'), findsOneWidget);
      expect(find.text('See all'), findsNothing);
    });
  });

  group('AppSearchField', () {
    testWidgets('reports typing and shows a clear button', (
      WidgetTester tester,
    ) async {
      String latest = '';
      await tester.pumpWidget(
        _wrap(AppSearchField(onChanged: (String value) => latest = value)),
      );

      expect(find.byTooltip('Clear search'), findsNothing);

      await tester.enterText(find.byType(TextField), 'dosa');
      await tester.pump();
      expect(latest, 'dosa');
      expect(find.byTooltip('Clear search'), findsOneWidget);
    });

    testWidgets('clearing resets text and notifies listeners', (
      WidgetTester tester,
    ) async {
      String latest = 'dosa';
      bool cleared = false;
      await tester.pumpWidget(
        _wrap(
          AppSearchField(
            onChanged: (String value) => latest = value,
            onClear: () => cleared = true,
          ),
        ),
      );

      await tester.enterText(find.byType(TextField), 'dosa');
      await tester.pump();
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pump();

      expect(latest, '');
      expect(cleared, isTrue);
      expect(find.text('dosa'), findsNothing);
      expect(find.byTooltip('Clear search'), findsNothing);
    });

    testWidgets('reports submitted queries', (WidgetTester tester) async {
      String submitted = '';
      await tester.pumpWidget(
        _wrap(AppSearchField(onSubmitted: (String value) => submitted = value)),
      );

      await tester.enterText(find.byType(TextField), 'biryani');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();

      expect(submitted, 'biryani');
    });
  });

  group('AppImageContainer', () {
    testWidgets('falls back to an emoji placeholder without a URL', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const AppImageContainer(emoji: '🍛', width: 120, height: 80)),
      );

      expect(find.text('🍛'), findsOneWidget);
      expect(find.byType(Image), findsNothing);
      expect(
        tester.getSize(find.byType(AppImageContainer)),
        const Size(120, 80),
      );
    });

    testWidgets('falls back to an icon placeholder when no emoji is set', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const AppImageContainer(icon: Icons.ramen_dining_rounded)),
      );

      expect(find.byIcon(Icons.ramen_dining_rounded), findsOneWidget);
    });
  });

  group('AppLoadingIndicator', () {
    testWidgets('shows a spinner with an optional label', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const AppLoadingIndicator(label: 'Loading recipes')),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading recipes'), findsOneWidget);
    });
  });

  group('AppEmptyState', () {
    testWidgets('renders icon, copy and optional action', (
      WidgetTester tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrap(
          AppEmptyState(
            icon: Icons.inbox_rounded,
            title: 'No recipes yet',
            message: 'Saved recipes will appear here.',
            actionLabel: 'Browse recipes',
            actionIcon: Icons.explore_outlined,
            onAction: () => tapped = true,
          ),
        ),
      );

      expect(find.byIcon(Icons.inbox_rounded), findsOneWidget);
      expect(find.byIcon(Icons.explore_outlined), findsOneWidget);
      expect(find.text('No recipes yet'), findsOneWidget);
      expect(find.text('Saved recipes will appear here.'), findsOneWidget);

      await tester.tap(find.text('Browse recipes'));
      expect(tapped, isTrue);
    });
  });

  group('AppErrorState', () {
    testWidgets('renders message and retries on tap', (
      WidgetTester tester,
    ) async {
      bool retried = false;
      await tester.pumpWidget(
        _wrap(
          AppErrorState(
            message: 'We could not load recipes right now.',
            onRetry: () => retried = true,
          ),
        ),
      );

      expect(find.text('Something went wrong'), findsOneWidget);
      expect(find.text('We could not load recipes right now.'), findsOneWidget);

      await tester.tap(find.text('Try again'));
      expect(retried, isTrue);
    });

    testWidgets('hides the retry button without a callback', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(_wrap(const AppErrorState(message: 'Offline.')));

      expect(find.text('Try again'), findsNothing);
    });
  });

  group('RecipeCard', () {
    testWidgets('vertical card shows recipe details and favorite state', (
      WidgetTester tester,
    ) async {
      bool? toggled;
      await tester.pumpWidget(
        _wrap(
          RecipeCard(
            recipe: recipe,
            category: category,
            isFavorite: false,
            onFavoriteToggle: (bool value) => toggled = value,
          ),
        ),
      );

      expect(find.text(recipe.title), findsOneWidget);
      expect(find.text('${category.emoji} ${category.name}'), findsOneWidget);
      expect(find.text('${recipe.totalMinutes} min'), findsOneWidget);
      expect(find.text('${recipe.calories} kcal'), findsOneWidget);
      expect(find.byTooltip('Vegetarian'), findsOneWidget);

      await tester.tap(find.byTooltip('Add to favorites'));
      expect(toggled, isTrue);
    });

    testWidgets('vertical card handles tap and filled favorite state', (
      WidgetTester tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrap(
          RecipeCard(
            recipe: recipe,
            category: category,
            isFavorite: true,
            onTap: () => tapped = true,
            onFavoriteToggle: (bool value) {},
          ),
        ),
      );

      expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);

      await tester.tap(find.text(recipe.title));
      expect(tapped, isTrue);
    });

    testWidgets('horizontal card fits a phone-width list row', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          SizedBox(
            width: 360,
            child: RecipeCard.horizontal(
              recipe: recipe,
              category: category,
              isFavorite: true,
              onFavoriteToggle: (bool value) {},
            ),
          ),
        ),
      );

      expect(find.text(recipe.title), findsOneWidget);
      expect(find.text('${recipe.totalMinutes} min'), findsOneWidget);
      expect(find.byTooltip('Remove from favorites'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
