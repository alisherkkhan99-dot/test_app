import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_exception.freezed.dart';

@freezed
sealed class AppException with _$AppException implements Exception {
  const AppException._();

  const factory AppException.network() = NetworkException;

  const factory AppException.timeout() = TimeoutException;

  const factory AppException.server({required int statusCode}) =
      ServerException;

  const factory AppException.api({required String apiMessage, String? code}) =
      ApiException;

  const factory AppException.cache() = CacheException;

  const factory AppException.unknown({Object? error}) = UnknownException;
}
