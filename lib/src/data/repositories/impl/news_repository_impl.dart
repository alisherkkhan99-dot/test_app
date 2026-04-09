import 'dart:convert';

import '../../../core/errors/dio_exception_handler.dart';
import '../../api/news_api.dart';
import '../../local/daos/favorite_article_dao.dart';
import '../../models/article_model.dart';
import '../news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsApi _api;
  final FavoriteArticleDao _favDao;

  NewsRepositoryImpl({
    required NewsApi api,
    required FavoriteArticleDao favDao,
  })  : _api = api,
        _favDao = favDao;

  @override
  Future<HeadlinesResult> getTopHeadlines({
    String? category,
    String? query,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final response = await _api.getTopHeadlines(
        category: category,
        query: query,
        page: page,
        pageSize: pageSize,
      );

      final favoriteUrls =
          (await _favDao.getAll()).map((f) => f.url).toSet();

      final articles = response.articles
          .where((a) => a.title != null && a.title != '[Removed]')
          .map((model) => _toArticle(model, favoriteUrls))
          .toList();

      return (articles: articles, totalResults: response.totalResults);
    } catch (e, st) {
      throw DioExceptionHandler.handle(e, st);
    }
  }

  @override
  Future<List<Article>> getFavorites() async {
    try {
      final rows = await _favDao.getAll();
      return rows.map((row) {
        final json = jsonDecode(row.jsonData) as Map<String, dynamic>;
        return Article.fromJson(json).copyWith(isFavorite: true);
      }).toList();
    } catch (e, st) {
      throw DioExceptionHandler.handle(e, st);
    }
  }

  @override
  Future<bool> toggleFavorite(Article article) async {
    final isFav = await _favDao.isFavorite(article.url);
    if (isFav) {
      await _favDao.remove(article.url);
      return false;
    } else {
      await _favDao.add(article.url, jsonEncode(article.toJson()));
      return true;
    }
  }

  @override
  Future<bool> isFavorite(String url) => _favDao.isFavorite(url);

  Article _toArticle(ArticleModel model, Set<String> favoriteUrls) {
    final url = model.url ?? '';
    return Article(
      title: model.title ?? '',
      description: model.description ?? '',
      url: url,
      imageUrl: model.imageUrl,
      publishedAt: model.publishedAt ?? '',
      sourceName: model.source?.name ?? 'Unknown',
      content: model.content,
      isFavorite: favoriteUrls.contains(url),
    );
  }
}
