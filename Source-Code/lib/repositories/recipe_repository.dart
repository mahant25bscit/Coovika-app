import '../data/local/seed_data.dart';
import '../models/category.dart';
import '../models/recipe.dart';

/// Contract for reading recipe and category data.
abstract class RecipeRepository {
  List<FoodCategory> getCategories();

  List<Recipe> getRecipes();

  Recipe? getRecipeById(String id);

  List<Recipe> getRecipesByCategory(String categoryId);
}

/// Offline-first implementation backed by the bundled [SeedData].
///
/// Later milestones can swap this for a persistent local or remote
/// implementation without touching the screens.
class InMemoryRecipeRepository implements RecipeRepository {
  const InMemoryRecipeRepository({
    this.categories = SeedData.categories,
    this.recipes = SeedData.recipes,
  });

  final List<FoodCategory> categories;
  final List<Recipe> recipes;

  @override
  List<FoodCategory> getCategories() =>
      List<FoodCategory>.unmodifiable(categories);

  @override
  List<Recipe> getRecipes() => List<Recipe>.unmodifiable(recipes);

  @override
  Recipe? getRecipeById(String id) {
    for (final Recipe recipe in recipes) {
      if (recipe.id == id) {
        return recipe;
      }
    }
    return null;
  }

  @override
  List<Recipe> getRecipesByCategory(String categoryId) {
    return recipes
        .where((Recipe recipe) => recipe.categoryId == categoryId)
        .toList(growable: false);
  }
}
