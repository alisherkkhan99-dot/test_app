import 'package:flutter/material.dart';
import 'package:get_time_ago/get_time_ago.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/article_model.dart';

class ArticleContent extends StatelessWidget {
  final Article article;

  const ArticleContent({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SourceDateRow(
            sourceName: article.sourceName,
            publishedAt: article.publishedAt,
          ),
          const SizedBox(height: 16),
          Text(article.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 12),
          if (article.description.isNotEmpty)
            Text(
              article.description,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.textTheme.bodySmall?.color,
              ),
            ),
          if (article.content != null && article.content!.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              article.content!.replaceAll(RegExp(r'\[.*?\]'), ''),
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 100),
          ],
        ],
      ),
    );
  }
}

class _SourceDateRow extends StatelessWidget {
  final String sourceName;
  final String publishedAt;

  const _SourceDateRow({required this.sourceName, required this.publishedAt});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            sourceName,
            style: theme.textTheme.labelMedium?.copyWith(color: AppColors.blue),
          ),
        ),
        const SizedBox(width: 12),
        Text(_formatDate(publishedAt), style: theme.textTheme.labelSmall),
      ],
    );
  }

  String _formatDate(String dateStr) {
    try {
      return GetTimeAgo.parse(DateTime.parse(dateStr));
    } catch (_) {
      return dateStr;
    }
  }
}
