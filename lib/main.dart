import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

import 'app.dart';
import 'src/core/constants/env.dart';
import 'src/core/logger/talker_provider.dart';

const List<Locale> supportedLocales = [Locale('en'), Locale('ru')];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Env.init();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: supportedLocales,
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      useOnlyLangCode: true,
      child: ProviderScope(
        observers: [TalkerRiverpodObserver(talker: talker)],
        child: const App(),
      ),
    ),
  );
}
