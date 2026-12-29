import '../repositories/recipe_repository.dart';

/// Lightweight dependency holder so features can depend on repository
/// abstractions without pulling in a state-management package yet.
class ServiceLocator {
  ServiceLocator._();

  static final ServiceLocator instance = ServiceLocator._();

  RecipeRepository? _recipeRepository;

  RecipeRepository get recipeRepository =>
      _recipeRepository ??= const InMemoryRecipeRepository();

  /// Replaces the registered repository, mainly useful in tests.
  void registerRecipeRepository(RecipeRepository repository) {
    _recipeRepository = repository;
  }

  /// Clears every registered dependency.
  void reset() {
    _recipeRepository = null;
  }
}
