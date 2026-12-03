import 'package:dio/dio.dart';

class OnlineTranslator {
  OnlineTranslator([Dio? dio]) : _dio = dio ?? Dio(BaseOptions(receiveTimeout: const Duration(seconds: 10)));

  final Dio _dio;

  Future<String> translate(String text, String from, String to) async {
    final response = await _dio.post<dynamic>(
      'https://translate.googleapis.com/translate_a/single',
      queryParameters: {'client': 'gtx', 'sl': from, 'tl': to, 'dt': 't'},
      data: {'q': text},
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    final parts = (response.data as List).first as List;
    return parts.map((part) => (part as List).first as String).join();
  }
}
