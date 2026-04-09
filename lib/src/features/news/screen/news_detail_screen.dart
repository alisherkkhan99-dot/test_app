import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/article_model.dart';
import '../../../data/providers/data_providers.dart';
import '../controller/news/news_controller.dart';
import '../../favorites/controller/favorites_controller.dart';
import '../widget/article_content.dart';
import '../widget/detail_app_bar.dart';

@RoutePage()
class NewsDetailScreen extends ConsumerStatefulWidget {
  final Article article;

  const NewsDetailScreen({super.key, required this.article});

  @override
  ConsumerState<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends ConsumerState<NewsDetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.article.isFavorite;
  }

  Future<void> _toggleFavorite() async {
    final repo = ref.read(newsRepositoryProvider);
    final result = await repo.toggleFavorite(widget.article);
    setState(() => _isFavorite = result);
    ref.invalidate(newsControllerProvider);
    ref.invalidate(favoritesControllerProvider);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          DetailAppBar(
            article: widget.article,
            isFavorite: _isFavorite,
            onBack: () => context.maybePop(),
            onToggleFavorite: _toggleFavorite,
          ),
          SliverToBoxAdapter(
            child: ArticleContent(article: widget.article),
          ),
        ],
      ),
    );
  }
}
