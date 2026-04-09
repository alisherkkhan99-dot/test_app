import 'package:dio/dio.dart';

import 'app_exception.dart';

abstract final class DioExceptionHandler {
  static AppException handle(Object error, [StackTrace? stackTrace]) {
    if (error is DioException) return _fromDio(error);
    if (error is AppException) return error;
    return AppException.unknown(error: error);
  }

  static AppException _fromDio(DioException e) {
    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => const AppException.timeout(),
      DioExceptionType.connectionError => const AppException.network(),
      DioExceptionType.badResponse => _fromResponse(e.response),
      DioExceptionType.cancel => const AppException.unknown(),
      DioExceptionType.badCertificate => const AppException.network(),
      DioExceptionType.unknown => _fromUnknown(e),
    };
  }

  static AppException _fromResponse(Response<dynamic>? response) {
    if (response == null) {
      return const AppException.server(statusCode: 0);
    }

    final statusCode = response.statusCode ?? 0;
    final data = response.data;

    if (data is Map<String, dynamic>) {
      final apiMessage = data['message'] as String?;
      if (apiMessage != null) {
        return AppException.api(
          apiMessage: apiMessage,
          code: data['code'] as String?,
        );
      }
    }

    return AppException.server(statusCode: statusCode);
  }

  static AppException _fromUnknown(DioException e) {
    final message = e.message;
    if (message != null &&
        (message.contains('SocketException') ||
            message.contains('NetworkException'))) {
      return const AppException.network();
    }
    return AppException.unknown(error: e);
  }
}
