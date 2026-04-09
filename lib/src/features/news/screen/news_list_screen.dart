import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../widget/news_list_body.dart';
import '../widget/search_app_bar.dart';

@RoutePage()
class NewsListScreen extends StatelessWidget {
  const NewsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const KeyboardDismisser(
      gestures: [
        GestureType.onTap,
        GestureType.onVerticalDragDown,
        GestureType.onHorizontalDragDown,
      ],
      child: Scaffold(
        appBar: SearchAppBar(),
        body: NewsListBody(),
      ),
    );
  }
}
