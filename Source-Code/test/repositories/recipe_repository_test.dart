import 'package:flutter_test/flutter_test.dart';

import 'package:coovika/data/local/seed_data.dart';
import 'package:coovika/repositories/recipe_repository.dart';

void main() {
  const RecipeRepository repository = InMemoryRecipeRepository();

  test('seed data exposes categories and recipes', () {
    expect(repository.getCategories(), isNotEmpty);
    expect(repository.getRecipes(), isNotEmpty);
    expect(repository.getCategories().length, SeedData.categories.length);
  });

  test('getRecipeById finds a known recipe and returns null otherwise', () {
    expect(repository.getRecipeById('masala-dosa')?.title, 'Masala Dosa');
    expect(repository.getRecipeById('missing'), isNull);
  });

  test('getRecipesByCategory filters recipes by category id', () {
    final recipes = repository.getRecipesByCategory('drinks');
    expect(recipes, isNotEmpty);
    expect(recipes.every((recipe) => recipe.categoryId == 'drinks'), isTrue);
  });

  test('returned lists are unmodifiable', () {
    expect(
      () => repository.getRecipes().add(SeedData.recipes.first),
      throwsUnsupportedError,
    );
  });
}
