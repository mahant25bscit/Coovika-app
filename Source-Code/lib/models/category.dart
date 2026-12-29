/// A food category such as Breakfast, Mains or Desserts.
class FoodCategory {
  const FoodCategory({
    required this.id,
    required this.name,
    required this.emoji,
  });

  factory FoodCategory.fromJson(Map<String, dynamic> json) {
    return FoodCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      emoji: json['emoji'] as String? ?? '🍽️',
    );
  }

  final String id;
  final String name;
  final String emoji;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'emoji': emoji,
  };
}
