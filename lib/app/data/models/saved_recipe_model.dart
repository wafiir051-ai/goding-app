import 'meal_model.dart';

class SavedRecipe {
  const SavedRecipe({required this.meal, required this.note});

  factory SavedRecipe.fromMap(String id, Map<String, dynamic> data) => SavedRecipe(
    meal: Meal(
      id: id,
      name: data['name'] as String? ?? '',
      thumbnail: data['thumbnail'] as String? ?? '',
      category: data['category'] as String? ?? '',
      area: data['area'] as String? ?? '',
    ),
    note: data['note'] as String? ?? '',
  );

  final Meal meal;
  final String note;

  Map<String, dynamic> toMap() => {
    'name': meal.name,
    'thumbnail': meal.thumbnail,
    'category': meal.category,
    'area': meal.area,
    'note': note,
  };
}
