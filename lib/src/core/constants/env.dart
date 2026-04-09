import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  Env._();

  static String get apiKey {
    final key = dotenv.env['API_KEY'];
    assert(key != null && key.isNotEmpty, 'API_KEY is missing in .env');
    return key!;
  }

  static Future<void> init() async {
    await dotenv.load(fileName: '.env');
  }
}
