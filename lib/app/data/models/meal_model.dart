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

  final String id;
  final String name;
  final String thumbnail;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;

  String get subtitle => [category, area].where((e) => e.isNotEmpty).join(' · ');
}
