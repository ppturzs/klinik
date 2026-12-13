import 'package:dio/dio.dart';

final Dio dio = Dio(BaseOptions(
  baseUrl: 'https://68ea2830f1eeb3f856e66434.mockapi.io/',
  connectTimeout: const Duration(seconds: 5),
  receiveTimeout: const Duration(seconds: 3),
));

class ApiClient {
  Future<Response> get(String path) async {
    try {
      final response = await dio.get(path); 
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> post(String path, dynamic data) async {
    try {
      final response = await dio.post(path, data: data); // ❌ jangan encodeFull
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> put(String path, dynamic data) async {
    try {
      final response = await dio.put(path, data: data); // ❌ jangan encodeFull
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }

  Future<Response> delete(String path) async {
    try {
      final response = await dio.delete(path); // ❌ jangan encodeFull
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
