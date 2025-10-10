import 'package:dio/dio.dart';
import 'package:blocshop/core/networking/api_constants.dart';
import 'package:blocshop/core/services/authentication_service.dart';

class DioFactory {
  static Dio getDio(AuthenticationService authService) {
    final dio = Dio();

    // Base options
    dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectionTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      headers: {
        'Accept': 'application/json',
      },
    );

    // Add interceptors
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token to requests
          final token = await authService.getToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          // Add Content-Type only for POST, PUT, PATCH requests
          if (options.method == 'POST' ||
              options.method == 'PUT' ||
              options.method == 'PATCH') {
            options.headers['Content-Type'] = 'application/json';
          }

          return handler.next(options);
        },
        onError: (error, handler) async {
          // Handle 401 Unauthorized errors
          if (error.response?.statusCode == 401) {
            await authService.clearAuthToken();
          }
          return handler.next(error);
        },
      ),
    );

    // Add logging interceptor in debug mode
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false,
        error: true,
      ),
    );

    return dio;
  }
}
