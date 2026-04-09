import 'package:easy_debounce/easy_debounce.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'search_query_controller.g.dart';

@riverpod
class SearchQuery extends _$SearchQuery {
  static const _tag = 'news-search';
  static const _delay = Duration(milliseconds: 500);

  @override
  String? build() => null;

  void update(String? query) {
    final value = (query != null && query.isEmpty) ? null : query;

    if (value == null) {
      EasyDebounce.cancel(_tag);
      state = null;
      return;
    }

    EasyDebounce.debounce(_tag, _delay, () {
      state = value;
    });
  }
}
