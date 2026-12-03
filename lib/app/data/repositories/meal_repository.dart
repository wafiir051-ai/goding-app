import '../models/meal_model.dart';
import '../remote/meal_remote_data_source.dart';

class MealRepository {
  MealRepository(this._remote);

  final MealRemoteDataSource _remote;

  Future<List<Meal>> search(String query) => _remote.search(query);

  Future<Meal?> detail(String id) => _remote.detail(id);
}
