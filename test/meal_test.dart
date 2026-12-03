import 'package:flutter_test/flutter_test.dart';
import 'package:limstore/app/data/models/meal_model.dart';

void main() {
  test('Meal.fromJson aman terhadap null dan menggabungkan bahan', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strMeal': 'Flan',
      'strMealThumb': null,
      'strIngredient1': 'Sugar',
      'strMeasure1': '100g',
      'strIngredient2': '',
    });
    expect(meal.thumbnail, '');
    expect(meal.ingredients, ['100g Sugar']);
  });
}
