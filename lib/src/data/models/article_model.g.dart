// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArticleModel _$ArticleModelFromJson(Map<String, dynamic> json) =>
    _ArticleModel(
      source: json['source'] == null
          ? null
          : SourceModel.fromJson(json['source'] as Map<String, dynamic>),
      author: json['author'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
      imageUrl: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      content: json['content'] as String?,
    );

Map<String, dynamic> _$ArticleModelToJson(_ArticleModel instance) =>
    <String, dynamic>{
      'source': instance.source?.toJson(),
      'author': instance.author,
      'title': instance.title,
      'description': instance.description,
      'url': instance.url,
      'urlToImage': instance.imageUrl,
      'publishedAt': instance.publishedAt,
      'content': instance.content,
    };

_SourceModel _$SourceModelFromJson(Map<String, dynamic> json) =>
    _SourceModel(id: json['id'] as String?, name: json['name'] as String?);

Map<String, dynamic> _$SourceModelToJson(_SourceModel instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_NewsResponse _$NewsResponseFromJson(Map<String, dynamic> json) =>
    _NewsResponse(
      status: json['status'] as String,
      totalResults: (json['totalResults'] as num).toInt(),
      articles: (json['articles'] as List<dynamic>)
          .map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NewsResponseToJson(_NewsResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'totalResults': instance.totalResults,
      'articles': instance.articles.map((e) => e.toJson()).toList(),
    };

_Article _$ArticleFromJson(Map<String, dynamic> json) => _Article(
  title: json['title'] as String,
  description: json['description'] as String,
  url: json['url'] as String,
  imageUrl: json['imageUrl'] as String?,
  publishedAt: json['publishedAt'] as String,
  sourceName: json['sourceName'] as String,
  content: json['content'] as String?,
  isFavorite: json['isFavorite'] as bool? ?? false,
);

Map<String, dynamic> _$ArticleToJson(_Article instance) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'url': instance.url,
  'imageUrl': instance.imageUrl,
  'publishedAt': instance.publishedAt,
  'sourceName': instance.sourceName,
  'content': instance.content,
  'isFavorite': instance.isFavorite,
};
