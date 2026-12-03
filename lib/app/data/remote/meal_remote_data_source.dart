import 'package:dio/dio.dart';

import '../models/meal_model.dart';

class MealRemoteDataSource {
  MealRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<Meal>> search(String query) => _meals('/search.php', {'s': query});

  Future<List<Meal>> byCategory(String category) => _meals('/filter.php', {'c': category});

  Future<List<String>> categories() async {
    final response = await _dio.get<Map<String, dynamic>>('/categories.php');
    final list = response.data?['categories'] as List? ?? const [];
    return [for (final item in list) (item as Map)['strCategory']?.toString() ?? ''];
  }

  Future<Meal?> detail(String id) async => (await _meals('/lookup.php', {'i': id})).firstOrNull;

  Future<List<Meal>> _meals(String path, Map<String, dynamic> query) async {
    final response = await _dio.get<Map<String, dynamic>>(path, queryParameters: query);
    final list = response.data?['meals'] as List? ?? const [];
    return [for (final item in list) Meal.fromJson(item as Map<String, dynamic>)];
  }
}
