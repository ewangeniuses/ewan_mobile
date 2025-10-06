import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<Response> post(String url, Map<String, dynamic> data, Options options) async {
    print("--> POST Request to $url with data: $data");
    try {
      print("----------------------reach here before----------------------");
      final response = await _dio.post(url, data: data, options: options);
      print("----------------------reach here after----------------------");
      print("--> Response: ${response.data}");
      return response;
    } on DioException catch (e) {
      print("DioException: ${e.response?.data ?? e.message}");
      throw Exception(e.response?.data ?? e.message);
    }
  }

  Future<Response> get(String url, Options options) async {
    print("--> GET Request to $url");
    try {
      print("----------------------reach here before----------------------");
      final response = await _dio.get(url, options: options);
      print("----------------------reach here after----------------------");
      print("--> Response: ${response.data}");
      return response;
    } on DioException catch (e) {
      print("DioException: ${e.response?.data ?? e.message}");
      throw Exception(e.response?.data ?? e.message);
    }
  }
}
