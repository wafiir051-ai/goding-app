import 'package:dio/dio.dart';

import '../models/meal_model.dart';

class MealRemoteDataSource {
  MealRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<Meal>> search(String query) => _meals('/search.php', {'s': query});

  Future<Meal?> detail(String id) async => (await _meals('/lookup.php', {'i': id})).firstOrNull;

  Future<List<Meal>> _meals(String path, Map<String, dynamic> query) async {
    final response = await _dio.get<Map<String, dynamic>>(path, queryParameters: query);
    final list = response.data?['meals'] as List? ?? const [];
    return [for (final item in list) Meal.fromJson(item as Map<String, dynamic>)];
  }
}
