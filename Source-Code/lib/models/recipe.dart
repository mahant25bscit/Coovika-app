/// A single recipe with everything needed to cook it.
class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    required this.prepMinutes,
    required this.cookMinutes,
    required this.servings,
    required this.calories,
    required this.isVegetarian,
    required this.ingredients,
    required this.steps,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      categoryId: json['categoryId'] as String,
      prepMinutes: json['prepMinutes'] as int? ?? 0,
      cookMinutes: json['cookMinutes'] as int? ?? 0,
      servings: json['servings'] as int? ?? 2,
      calories: json['calories'] as int? ?? 0,
      isVegetarian: json['isVegetarian'] as bool? ?? true,
      ingredients: List<String>.from(
        (json['ingredients'] as List<dynamic>?) ?? const <String>[],
      ),
      steps: List<String>.from(
        (json['steps'] as List<dynamic>?) ?? const <String>[],
      ),
    );
  }

  final String id;
  final String title;
  final String description;
  final String categoryId;
  final int prepMinutes;
  final int cookMinutes;
  final int servings;
  final int calories;
  final bool isVegetarian;
  final List<String> ingredients;
  final List<String> steps;

  /// Total time from fridge to plate, in minutes.
  int get totalMinutes => prepMinutes + cookMinutes;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'title': title,
    'description': description,
    'categoryId': categoryId,
    'prepMinutes': prepMinutes,
    'cookMinutes': cookMinutes,
    'servings': servings,
    'calories': calories,
    'isVegetarian': isVegetarian,
    'ingredients': ingredients,
    'steps': steps,
  };
}
