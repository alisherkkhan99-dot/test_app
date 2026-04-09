import '../models/article_model.dart';

typedef HeadlinesResult = ({List<Article> articles, int totalResults});

abstract interface class NewsRepository {
  Future<HeadlinesResult> getTopHeadlines({
    String? category,
    String? query,
    int page = 1,
    int pageSize = 20,
  });

  Future<List<Article>> getFavorites();

  Future<bool> toggleFavorite(Article article);

  Future<bool> isFavorite(String url);
}
