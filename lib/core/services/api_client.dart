import 'package:dio/dio.dart';
import 'package:sfrchat/data/repositories/controller/repo/authRepository.dart';

class ApiClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://your-api.com/api', // replace with your Laravel URL
    ),
  );

  ApiClient() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await AuthRepository().getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (e, handler) => handler.next(e),
      ),
    );
  }

  Dio get client => _dio;
}

final apiClient = ApiClient();
