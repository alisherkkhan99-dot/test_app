import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_model.freezed.dart';

@freezed
abstract class NewsCategory with _$NewsCategory {
  const factory NewsCategory({required String id, required String nameKey}) =
      _NewsCategory;
}
