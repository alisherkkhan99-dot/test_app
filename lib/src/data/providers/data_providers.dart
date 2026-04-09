import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/network/dio_client.dart';
import '../api/news_api.dart';
import '../local/database/app_database.dart';
import '../local/daos/favorite_article_dao.dart';
import '../repositories/impl/news_repository_impl.dart';
import '../repositories/news_repository.dart';

part 'data_providers.g.dart';

@Riverpod(keepAlive: true)
NewsApi newsApi(Ref ref) {
  return NewsApi(DioClient.instance);
}

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  return AppDatabase();
}

@Riverpod(keepAlive: true)
FavoriteArticleDao favoriteArticleDao(Ref ref) {
  return FavoriteArticleDao(ref.watch(appDatabaseProvider));
}

@Riverpod(keepAlive: true)
NewsRepository newsRepository(Ref ref) {
  return NewsRepositoryImpl(
    api: ref.watch(newsApiProvider),
    favDao: ref.watch(favoriteArticleDaoProvider),
  );
}
