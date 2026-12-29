import 'package:flutter_test/flutter_test.dart';

import 'package:coovika/models/category.dart';
import 'package:coovika/models/recipe.dart';

void main() {
  group('Recipe', () {
    final Recipe recipe = Recipe.fromJson(<String, dynamic>{
      'id': 'paneer-tikka',
      'title': 'Paneer Tikka',
      'description': 'Char-grilled paneer skewers.',
      'categoryId': 'snacks',
      'prepMinutes': 20,
      'cookMinutes': 15,
      'servings': 3,
      'calories': 280,
      'isVegetarian': true,
      'ingredients': <String>['Paneer', 'Yogurt'],
      'steps': <String>['Marinate', 'Grill'],
    });

    test('computes total time from prep and cook minutes', () {
      expect(recipe.totalMinutes, 35);
    });

    test('round-trips through JSON', () {
      expect(recipe.toJson()['id'], 'paneer-tikka');
      expect(recipe.toJson()['ingredients'], <String>['Paneer', 'Yogurt']);
      expect(recipe.toJson()['servings'], 3);
    });
  });

  group('FoodCategory', () {
    test('round-trips through JSON with fallback emoji', () {
      const FoodCategory category = FoodCategory(
        id: 'mains',
        name: 'Mains',
        emoji: '🍛',
      );
      expect(FoodCategory.fromJson(category.toJson()).name, 'Mains');
      expect(
        FoodCategory.fromJson(<String, dynamic>{'id': 'x', 'name': 'Other'})
            .emoji,
        '🍽️',
      );
    });
  });
}
