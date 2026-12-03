import 'package:dio/dio.dart';

import '../models/tutorial_model.dart';

class TutorialRemoteDataSource {
  TutorialRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<Tutorial>> list(String tag) async {
    final response = await _dio.get<List<dynamic>>(
      '/articles',
      queryParameters: {'per_page': 50, 'tag': tag.isEmpty ? 'tutorial' : tag},
    );
    return [for (final item in response.data ?? const []) Tutorial.fromJson(item as Map<String, dynamic>)];
  }

  Future<Tutorial> detail(String id) async {
    final response = await _dio.get<Map<String, dynamic>>('/articles/$id');
    return Tutorial.fromJson(response.data!);
  }
}
