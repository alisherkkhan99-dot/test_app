import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../data/models/article_model.dart';

part 'news_state.freezed.dart';

@freezed
abstract class NewsState with _$NewsState {
  const NewsState._();

  const factory NewsState({
    @Default([]) List<Article> articles,
    @Default(1) int currentPage,
    @Default(true) bool hasMore,
    @Default(false) bool isLoadingMore,
    AppException? paginationError,
  }) = _NewsState;

  @override
  String toString() =>
      'NewsState(articles: ${articles.length}, page: $currentPage, '
      'hasMore: $hasMore, isLoadingMore: $isLoadingMore, '
      'paginationError: $paginationError)';
}
