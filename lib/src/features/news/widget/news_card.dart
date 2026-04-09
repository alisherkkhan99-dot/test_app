import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get_time_ago/get_time_ago.dart';

import '../../../data/models/article_model.dart';

class NewsCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const NewsCard({super.key, required this.article, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: article.imageUrl != null && article.imageUrl!.isNotEmpty
                  ? ExtendedImage.network(
                      article.imageUrl!,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      cache: true,
                      loadStateChanged: (state) {
                        if (state.extendedImageLoadState == LoadState.loading) {
                          return Container(
                            width: 120,
                            height: 120,
                            color: theme.dividerColor.withValues(alpha: 0.3),
                            child: const Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          );
                        }
                        if (state.extendedImageLoadState == LoadState.failed) {
                          return Container(
                            width: 120,
                            height: 120,
                            color: theme.dividerColor.withValues(alpha: 0.3),
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              color: theme.disabledColor,
                            ),
                          );
                        }
                        return null;
                      },
                    )
                  : Container(
                      width: 120,
                      height: 120,
                      color: theme.dividerColor.withValues(alpha: 0.3),
                      child: Icon(
                        Icons.image_outlined,
                        color: theme.disabledColor,
                        size: 32,
                      ),
                    ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.sourceName,
                      style: theme.textTheme.labelMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      article.title,
                      style: theme.textTheme.titleSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _formatDate(article.publishedAt),
                      style: theme.textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return GetTimeAgo.parse(date);
    } catch (_) {
      return dateStr;
    }
  }
}
