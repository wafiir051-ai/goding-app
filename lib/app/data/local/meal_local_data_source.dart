import 'package:hive_ce/hive.dart';

import '../models/meal_model.dart';

class MealLocalDataSource {
  static const _boxName = 'meal_cache';
  static const _categoriesKey = 'categories';

  static Future<void> open() => Hive.openBox<List<dynamic>>(_boxName);

  Box<List<dynamic>> get _box => Hive.box<List<dynamic>>(_boxName);

  List<Meal>? meals(String category) => _box.get('meals:$category')?.cast<Meal>();

  Future<void> saveMeals(String category, List<Meal> meals) => _box.put('meals:$category', meals);

  List<String> categories() => _box.get(_categoriesKey)?.cast<String>() ?? const [];

  Future<void> saveCategories(List<String> names) => _box.put(_categoriesKey, names);
}
