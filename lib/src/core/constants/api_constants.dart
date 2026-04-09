import 'env.dart';

class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://newsapi.org/v2';
  static String get apiKey => Env.apiKey;

  static const String topHeadlines = '/top-headlines';
  static const String everything = '/everything';

  static const String defaultCountry = 'us';
}
