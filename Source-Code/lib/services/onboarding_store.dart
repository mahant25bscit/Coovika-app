import 'package:shared_preferences/shared_preferences.dart';

/// Persists whether the first-launch onboarding has been completed.
abstract class OnboardingStore {
  Future<bool> isOnboardingComplete();

  Future<void> markOnboardingComplete();
}

/// [OnboardingStore] backed by [SharedPreferences] on Android, web and desktop.
class SharedPreferencesOnboardingStore implements OnboardingStore {
  const SharedPreferencesOnboardingStore();

  static const String storageKey = 'coovika.onboarding_complete';

  @override
  Future<bool> isOnboardingComplete() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(storageKey) ?? false;
  }

  @override
  Future<void> markOnboardingComplete() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(storageKey, true);
  }
}

/// In-memory store for tests and previews.
class InMemoryOnboardingStore implements OnboardingStore {
  InMemoryOnboardingStore({this.completed = false});

  bool completed;

  @override
  Future<bool> isOnboardingComplete() async => completed;

  @override
  Future<void> markOnboardingComplete() async {
    completed = true;
  }
}
