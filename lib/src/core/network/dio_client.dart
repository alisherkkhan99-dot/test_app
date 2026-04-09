import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

import '../constants/api_constants.dart';
import '../logger/talker_provider.dart';

class DioClient {
  DioClient._();

  static Dio? _dio;

  static Dio get instance => _dio ??= _create();

  static Dio _create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters['apiKey'] = ApiConstants.apiKey;
          handler.next(options);
        },
      ),
      TalkerDioLogger(
        talker: talker,
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: true,
          printResponseHeaders: false,
          printResponseMessage: true,
        ),
      ),
    ]);

    return dio;
  }
}
