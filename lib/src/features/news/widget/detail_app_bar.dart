import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/article_model.dart';

class DetailAppBar extends StatelessWidget {
  final Article article;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onToggleFavorite;

  const DetailAppBar({
    super.key,
    required this.article,
    required this.isFavorite,
    required this.onBack,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SliverAppBar(
      expandedHeight: article.imageUrl != null ? 260 : 0,
      pinned: true,
      leading: _AppBarIconButton(icon: Icons.arrow_back, onPressed: onBack),
      actions: [
        _AppBarIconButton(
          icon: isFavorite ? Icons.bookmark : Icons.bookmark_outline,
          color: isFavorite ? AppColors.blue : Colors.white,
          onPressed: onToggleFavorite,
        ),
      ],
      flexibleSpace: article.imageUrl != null
          ? FlexibleSpaceBar(
              background: ExtendedImage.network(
                article.imageUrl!,
                fit: BoxFit.cover,
                cache: true,
                loadStateChanged: (state) {
                  if (state.extendedImageLoadState == LoadState.failed) {
                    return Container(
                      color: theme.dividerColor,
                      child: const Icon(Icons.image_not_supported_outlined),
                    );
                  }
                  return null;
                },
              ),
            )
          : null,
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _AppBarIconButton({
    required this.icon,
    this.color = Colors.white,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.black38,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Icon(icon, color: color, size: 24),
      ),
      onPressed: onPressed,
    );
  }
}
