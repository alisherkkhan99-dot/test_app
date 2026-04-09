import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../tables/favorite_articles.dart';

part 'favorite_article_dao.g.dart';

@DriftAccessor(tables: [FavoriteArticles])
class FavoriteArticleDao extends DatabaseAccessor<AppDatabase>
    with _$FavoriteArticleDaoMixin {
  FavoriteArticleDao(super.db);

  Future<List<FavoriteArticle>> getAll() {
    return (select(favoriteArticles)
          ..orderBy([(t) => OrderingTerm.desc(t.savedAt)]))
        .get();
  }

  Future<bool> isFavorite(String articleUrl) async {
    final result = await (select(favoriteArticles)
          ..where((t) => t.url.equals(articleUrl)))
        .getSingleOrNull();
    return result != null;
  }

  Future<void> add(String articleUrl, String jsonData) {
    return into(favoriteArticles).insertOnConflictUpdate(
      FavoriteArticlesCompanion.insert(
        url: articleUrl,
        jsonData: jsonData,
      ),
    );
  }

  Future<void> remove(String articleUrl) {
    return (delete(favoriteArticles)
          ..where((t) => t.url.equals(articleUrl)))
        .go();
  }
}
