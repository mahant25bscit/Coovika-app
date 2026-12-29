import '../repositories/recipe_repository.dart';
import 'onboarding_store.dart';

/// Lightweight dependency holder so features can depend on repository and
/// storage abstractions without pulling in a state-management package yet.
class ServiceLocator {
  ServiceLocator._();

  static final ServiceLocator instance = ServiceLocator._();

  RecipeRepository? _recipeRepository;
  OnboardingStore? _onboardingStore;

  RecipeRepository get recipeRepository =>
      _recipeRepository ??= const InMemoryRecipeRepository();

  OnboardingStore get onboardingStore =>
      _onboardingStore ??= const SharedPreferencesOnboardingStore();

  /// Replaces the registered repository, mainly useful in tests.
  void registerRecipeRepository(RecipeRepository repository) {
    _recipeRepository = repository;
  }

  /// Replaces the registered onboarding store, mainly useful in tests.
  void registerOnboardingStore(OnboardingStore store) {
    _onboardingStore = store;
  }

  /// Clears every registered dependency.
  void reset() {
    _recipeRepository = null;
    _onboardingStore = null;
  }
}
