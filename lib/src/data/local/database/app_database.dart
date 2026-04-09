import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../daos/favorite_article_dao.dart';
import '../tables/favorite_articles.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [FavoriteArticles], daos: [FavoriteArticleDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'news_app_db');
  }
}
