import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../data/models/article_model.dart';
import '../../../../data/models/category_model.dart';
import '../../../../data/providers/data_providers.dart';
import 'news_state.dart';
import '../selected_category/selected_category_controller.dart';
import '../search_query/search_query_controller.dart';

part 'news_controller.g.dart';

const _pageSize = 20;

@riverpod
class NewsController extends _$NewsController {
  @override
  Future<NewsState> build() {
    ref.watch(selectedCategoryProvider);
    ref.watch(searchQueryProvider);
    return _fetchPage(1);
  }

  Future<NewsState> _fetchPage(int page) async {
    final repo = ref.read(newsRepositoryProvider);
    final category = ref.read(selectedCategoryProvider);
    final query = ref.read(searchQueryProvider);
    final result = await repo.getTopHeadlines(
      category: category?.id,
      query: query,
      page: page,
    );
    return NewsState(
      articles: result.articles,
      currentPage: page,
      hasMore: result.articles.isNotEmpty &&
          (page * _pageSize) < result.totalResults,
    );
  }

  Future<void> fetchNextPage() async {
    final current = state.value;
    if (current == null ||
        current.isLoadingMore ||
        !current.hasMore ||
        current.paginationError != null) {
      return;
    }

    state = AsyncData(current.copyWith(isLoadingMore: true));

    try {
      final nextPage = current.currentPage + 1;
      final repo = ref.read(newsRepositoryProvider);
      final category = ref.read(selectedCategoryProvider);
      final query = ref.read(searchQueryProvider);
      final result = await repo.getTopHeadlines(
        category: category?.id,
        query: query,
        page: nextPage,
      );

      state = AsyncData(
        current.copyWith(
          articles: [...current.articles, ...result.articles],
          currentPage: nextPage,
          hasMore: result.articles.isNotEmpty &&
              (nextPage * _pageSize) < result.totalResults,
          isLoadingMore: false,
          paginationError: null,
        ),
      );
    } on Exception catch (e) {
      final appException = e is AppException
          ? e
          : const AppException.unknown();
      state = AsyncData(
        current.copyWith(
          isLoadingMore: false,
          paginationError: appException,
        ),
      );
    }
  }

  void clearPaginationError() {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(paginationError: null));
  }

  void retryPagination() {
    clearPaginationError();
    fetchNextPage();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchPage(1));
  }

  Future<void> setCategory(NewsCategory? category) async {
    ref.read(selectedCategoryProvider.notifier).set(category);
  }

  Future<void> toggleFavorite(Article article) async {
    final repo = ref.read(newsRepositoryProvider);
    final isFav = await repo.toggleFavorite(article);
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        articles: current.articles
            .map(
              (a) => a.url == article.url ? a.copyWith(isFavorite: isFav) : a,
            )
            .toList(),
      ),
    );
  }
}
