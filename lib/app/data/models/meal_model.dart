import 'package:hive_ce/hive.dart';

part 'meal_model.g.dart';

@HiveType(typeId: 0)
class Meal {
  const Meal({
    required this.id,
    required this.name,
    this.thumbnail = '',
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    String text(String key) => json[key]?.toString().trim() ?? '';
    return Meal(
      id: text('idMeal'),
      name: text('strMeal'),
      thumbnail: text('strMealThumb'),
      category: text('strCategory'),
      area: text('strArea'),
      instructions: text('strInstructions'),
      ingredients: [
        for (var i = 1; i <= 20; i++)
          if (text('strIngredient$i').isNotEmpty) '${text('strMeasure$i')} ${text('strIngredient$i')}'.trim(),
      ],
    );
  }

  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String thumbnail;
  @HiveField(3)
  final String category;
  @HiveField(4)
  final String area;
  @HiveField(5)
  final String instructions;
  @HiveField(6)
  final List<String> ingredients;

  String get subtitle => [category, area].where((e) => e.isNotEmpty).join(' · ');
}
