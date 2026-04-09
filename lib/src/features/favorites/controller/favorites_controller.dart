import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/models/article_model.dart';
import '../../../data/providers/data_providers.dart';

part 'favorites_controller.g.dart';

@riverpod
class FavoritesController extends _$FavoritesController {
  @override
  Future<List<Article>> build() => _fetch();

  Future<List<Article>> _fetch() {
    final repo = ref.read(newsRepositoryProvider);
    return repo.getFavorites();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetch);
  }

  Future<void> toggleFavorite(Article article) async {
    final repo = ref.read(newsRepositoryProvider);
    await repo.toggleFavorite(article);
    await refresh();
  }
}
