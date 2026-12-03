import '../local/meal_local_data_source.dart';
import '../models/meal_model.dart';
import '../remote/meal_remote_data_source.dart';

class MealRepository {
  MealRepository(this._remote, this._local);

  final MealRemoteDataSource _remote;
  final MealLocalDataSource _local;

  Future<List<Meal>> find({String query = '', String category = ''}) async {
    try {
      if (category.isEmpty) {
        final meals = await _remote.search(query);
        if (query.isEmpty) await _local.saveMeals('', meals);
        return meals;
      }
      final meals = await _remote.byCategory(category);
      await _local.saveMeals(category, meals);
      return _match(meals, query);
    } catch (_) {
      final cached = _local.meals(category);
      if (cached == null) rethrow;
      return _match(cached, query);
    }
  }

  List<Meal> _match(List<Meal> meals, String query) {
    final text = query.toLowerCase();
    return meals.where((meal) => meal.name.toLowerCase().contains(text)).toList();
  }

  Future<List<String>> categories() async {
    try {
      final names = await _remote.categories();
      await _local.saveCategories(names);
      return names;
    } catch (_) {
      return _local.categories();
    }
  }

  Future<Meal?> detail(String id) => _remote.detail(id);
}
