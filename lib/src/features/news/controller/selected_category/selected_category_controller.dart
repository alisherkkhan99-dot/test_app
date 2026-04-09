import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/models/category_model.dart';

part 'selected_category_controller.g.dart';

const List<NewsCategory> newsCategories = [
  NewsCategory(id: 'general', nameKey: 'categories.general'),
  NewsCategory(id: 'business', nameKey: 'categories.business'),
  NewsCategory(id: 'entertainment', nameKey: 'categories.entertainment'),
  NewsCategory(id: 'health', nameKey: 'categories.health'),
  NewsCategory(id: 'science', nameKey: 'categories.science'),
  NewsCategory(id: 'sports', nameKey: 'categories.sports'),
  NewsCategory(id: 'technology', nameKey: 'categories.technology'),
];

@riverpod
class SelectedCategory extends _$SelectedCategory {
  @override
  NewsCategory? build() => null;

  void set(NewsCategory? category) {
    state = category;
  }
}
