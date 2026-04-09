import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/router/app_router.gr.dart';
import '../controller/news/news_controller.dart';
import 'error_view.dart';
import 'news_card.dart';
import 'news_shimmer.dart';

class NewsListBody extends ConsumerStatefulWidget {
  const NewsListBody({super.key});

  @override
  ConsumerState<NewsListBody> createState() => _NewsListBodyState();
}

class _NewsListBodyState extends ConsumerState<NewsListBody> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.maxScrollExtent > 0 && pos.pixels >= pos.maxScrollExtent - 200) {
      ref.read(newsControllerProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final newsState = ref.watch(newsControllerProvider);
    final theme = Theme.of(context);

    ref.listen(newsControllerProvider, (prev, next) {
      final prevError = prev?.value?.paginationError;
      final nextError = next.value?.paginationError;
      if (nextError != null && nextError != prevError) {
        _showPaginationErrorSnackBar(context, nextError);
      }
    });

    return newsState.when(
      loading: () => const NewsShimmer(),
      error: (error, _) => ErrorView(
        error: error,
        onRetry: () => ref.read(newsControllerProvider.notifier).refresh(),
      ),
      data: (news) {
        if (news.articles.isEmpty) {
          return Center(
            child: Text('no_results'.tr(), style: theme.textTheme.bodyMedium),
          );
        }

        final showPaginationError = news.paginationError != null;

        return RefreshIndicator(
          onRefresh: () => ref.read(newsControllerProvider.notifier).refresh(),
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            itemCount:
                news.articles.length +
                (news.isLoadingMore || showPaginationError ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == news.articles.length) {
                if (showPaginationError) {
                  return _PaginationErrorTile(
                    onRetry: () => ref
                        .read(newsControllerProvider.notifier)
                        .retryPagination(),
                  );
                }
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator.adaptive()),
                );
              }
              final article = news.articles[index];
              return NewsCard(
                article: article,
                onTap: () =>
                    context.pushRoute(NewsDetailRoute(article: article)),
              );
            },
          ),
        );
      },
    );
  }

  void _showPaginationErrorSnackBar(BuildContext context, AppException error) {
    final message = _paginationErrorMessage(error);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: SnackBarAction(
            label: 'retry'.tr(),
            onPressed: () =>
                ref.read(newsControllerProvider.notifier).retryPagination(),
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
  }

  static String _paginationErrorMessage(AppException error) {
    return switch (error) {
      NetworkException() => 'error_network'.tr(),
      TimeoutException() => 'error_timeout'.tr(),
      ServerException(:final statusCode) => 'error_server'.tr(
        namedArgs: {'statusCode': statusCode.toString()},
      ),
      ApiException(:final apiMessage) => 'error_api'.tr(
        namedArgs: {'message': apiMessage},
      ),
      CacheException() => 'error_cache'.tr(),
      UnknownException() => 'error_unknown'.tr(),
    };
  }
}

class _PaginationErrorTile extends StatelessWidget {
  final VoidCallback onRetry;

  const _PaginationErrorTile({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'error_title'.tr(),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          // const SizedBox(width: 8),
          // TextButton(onPressed: onRetry, child: Text('retry'.tr())),
        ],
      ),
    );
  }
}
