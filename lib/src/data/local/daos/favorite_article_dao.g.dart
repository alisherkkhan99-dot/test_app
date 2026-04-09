// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_article_dao.dart';

// ignore_for_file: type=lint
mixin _$FavoriteArticleDaoMixin on DatabaseAccessor<AppDatabase> {
  $FavoriteArticlesTable get favoriteArticles =>
      attachedDatabase.favoriteArticles;
  FavoriteArticleDaoManager get managers => FavoriteArticleDaoManager(this);
}

class FavoriteArticleDaoManager {
  final _$FavoriteArticleDaoMixin _db;
  FavoriteArticleDaoManager(this._db);
  $$FavoriteArticlesTableTableManager get favoriteArticles =>
      $$FavoriteArticlesTableTableManager(
        _db.attachedDatabase,
        _db.favoriteArticles,
      );
}
