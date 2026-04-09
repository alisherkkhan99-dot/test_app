import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_colors.dart';

class ErrorView extends StatelessWidget {
  final Object? error;
  final VoidCallback onRetry;

  const ErrorView({super.key, this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (icon, message) = _resolve(error);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: theme.disabledColor),
            const SizedBox(height: 16),
            Text(
              'error_title'.tr(),
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text('retry'.tr()),
              style: FilledButton.styleFrom(backgroundColor: AppColors.blue),
            ),
          ],
        ),
      ),
    );
  }

  static (IconData, String) _resolve(Object? error) {
    if (error is! AppException) {
      return (Icons.wifi_off_rounded, 'error_network'.tr());
    }

    return switch (error) {
      NetworkException() => (Icons.wifi_off_rounded, 'error_network'.tr()),
      TimeoutException() => (Icons.timer_off_rounded, 'error_timeout'.tr()),
      ServerException(:final statusCode) => (
        Icons.cloud_off_rounded,
        _serverMessage(statusCode),
      ),
      ApiException(:final apiMessage) => (
        Icons.error_outline_rounded,
        'error_api'.tr(namedArgs: {'message': apiMessage}),
      ),
      CacheException() => (Icons.storage_rounded, 'error_cache'.tr()),
      UnknownException() => (Icons.warning_amber_rounded, 'error_unknown'.tr()),
    };
  }

  static String _serverMessage(int statusCode) {
    return switch (statusCode) {
      401 => 'error_server_401'.tr(),
      403 => 'error_server_403'.tr(),
      404 => 'error_server_404'.tr(),
      429 => 'error_server_429'.tr(),
      _ => 'error_server'.tr(namedArgs: {'statusCode': statusCode.toString()}),
    };
  }
}
