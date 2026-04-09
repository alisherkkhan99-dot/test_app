import '../../models/article_model.dart';
import '../news_repository.dart';
import 'mock_data.dart';

class MockNewsRepository implements NewsRepository {
  final Set<String> _favoriteUrls = {};
  static const _networkDelay = Duration(milliseconds: 800);
  @override
  Future<HeadlinesResult> getTopHeadlines({
    String? category,
    String? query,
    int page = 1,
    int pageSize = 20,
  }) async {
    await Future<void>.delayed(_networkDelay);

    var filtered = MockData.getByCategory(category);
    filtered = MockData.search(filtered, query);
    final totalResults = filtered.length;

    final start = (page - 1) * pageSize;
    if (start >= filtered.length) {
      return (articles: <Article>[], totalResults: totalResults);
    }
    final end = (start + pageSize).clamp(0, filtered.length);
    final articles = filtered
        .sublist(start, end)
        .map((a) => a.copyWith(isFavorite: _favoriteUrls.contains(a.url)))
        .toList();

    return (articles: articles, totalResults: totalResults);
  }

  @override
  Future<List<Article>> getFavorites() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));

    return MockData.articles
        .where((a) => _favoriteUrls.contains(a.url))
        .map((a) => a.copyWith(isFavorite: true))
        .toList();
  }

  @override
  Future<bool> toggleFavorite(Article article) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));

    if (_favoriteUrls.contains(article.url)) {
      _favoriteUrls.remove(article.url);
      return false;
    } else {
      _favoriteUrls.add(article.url);
      return true;
    }
  }

  @override
  Future<bool> isFavorite(String url) async {
    return _favoriteUrls.contains(url);
  }
}
