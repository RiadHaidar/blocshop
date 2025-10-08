import 'package:dio/dio.dart';
import 'api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(
            message: 'Connection timeout. Please try again.',
            code: 408,
          );

        case DioExceptionType.badResponse:
          return _handleBadResponse(error.response);

        case DioExceptionType.cancel:
          return ApiErrorModel(
            message: 'Request was cancelled',
            code: 499,
          );

        case DioExceptionType.connectionError:
          return ApiErrorModel(
            message: 'No internet connection',
            code: 503,
          );

        case DioExceptionType.badCertificate:
          return ApiErrorModel(
            message: 'Bad certificate',
            code: 495,
          );

        case DioExceptionType.unknown:
          return ApiErrorModel(
            message: 'An unexpected error occurred',
            code: 520,
          );
      }
    }

    return ApiErrorModel(
      message: 'An unexpected error occurred',
      code: 520,
    );
  }

  static ApiErrorModel _handleBadResponse(Response? response) {
    if (response?.data != null && response!.data is Map<String, dynamic>) {
      try {
        return ApiErrorModel.fromJson(response.data as Map<String, dynamic>);
      } catch (e) {
        return ApiErrorModel(
          message: response.statusMessage ?? 'Server error occurred',
          code: response.statusCode,
        );
      }
    }

    return ApiErrorModel(
      message: response?.statusMessage ?? 'Server error occurred',
      code: response?.statusCode ?? 500,
    );
  }
}
