import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../models/article_model.dart';

class NewsApi {
  final Dio _dio;

  NewsApi(this._dio);

  Future<NewsResponse> getTopHeadlines({
    String country = ApiConstants.defaultCountry,
    String? category,
    String? query,
    int page = 1,
    int pageSize = 20,
  }) async {
    final params = <String, dynamic>{
      'country': country,
      'page': page,
      'pageSize': pageSize,
    };

    if (category != null && category.isNotEmpty) {
      params['category'] = category;
    }
    if (query != null && query.isNotEmpty) {
      params['q'] = query;
    }

    final response = await _dio.get(
      ApiConstants.topHeadlines,
      queryParameters: params,
    );

    return NewsResponse.fromJson(response.data as Map<String, dynamic>);
  }
}
