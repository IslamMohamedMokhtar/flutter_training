import 'package:dio/dio.dart';

class DioService {
  final Dio _dio;
  String? _token; // Store the token

  DioService(this._dio) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        print('Sending request to ${options.baseUrl}${options.path}');

        // Add Authorization header if token is available
        if (_token != null) {
          options.headers['Authorization'] = 'Bearer $_token';
        }

        return handler.next(options);
      },
      onResponse: (response, handler) {
        print('Response received: ${response.data}');
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        print('Request error: ${e.message}');
        return handler.next(e);
      },
    ));
  }

  // Function to update the token dynamically
  void setToken(String token) {
    _token = token;
    print('Token updated: $token');
  }

  Future<Response?> get(String endpoint) async {
    try {
      return await _dio.get(endpoint);
    } catch (e) {
      print('GET Error: $e');
      return null;
    }
  }

  Future<T?> post<T>(
      String endpoint,
      Map<String, dynamic> data, {
        required T Function(Map<String, dynamic>) fromJson,
      }) async {
    try {
      final response = await _dio.post(endpoint, data: data);

      if (response.data != null) {
        return fromJson(response.data);
      }
    } catch (e) {
      print('POST Error: $e');
    }
    return null;
  }


  Future<Response?> put(String endpoint, Map<String, dynamic> data) async {
    try {
      return await _dio.put(endpoint, data: data);
    } catch (e) {
      print('PUT Error: $e');
      return null;
    }
  }

  Future<Response?> delete(String endpoint) async {
    try {
      return await _dio.delete(endpoint);
    } catch (e) {
      print('DELETE Error: $e');
      return null;
    }
  }
}
