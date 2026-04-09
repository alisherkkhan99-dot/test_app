import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/search_query/search_query_controller.dart';
import '../controller/selected_category/selected_category_controller.dart';
import '../controller/news/news_controller.dart';
import 'category_chips.dart';

class SearchAppBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const SearchAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 48);

  @override
  ConsumerState<SearchAppBar> createState() => _SearchAppBarState();
}

class _SearchAppBarState extends ConsumerState<SearchAppBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onClear() {
    _controller.clear();
    ref.read(searchQueryProvider.notifier).update(null);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final query = ref.watch(searchQueryProvider);

    return AppBar(
      titleSpacing: 16,
      title: TextField(
        controller: _controller,
        onChanged: (v) => ref
            .read(searchQueryProvider.notifier)
            .update(v.isEmpty ? null : v),
        style: theme.textTheme.bodyLarge,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'search'.tr(),
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: theme.disabledColor,
          ),
          prefixIcon: Icon(
            Icons.search,
            size: 20,
            color: theme.disabledColor,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 36,
            minHeight: 36,
          ),
          suffixIcon: query != null && query.isNotEmpty
              ? GestureDetector(
                  onTap: _onClear,
                  child: Icon(
                    Icons.close,
                    size: 18,
                    color: theme.disabledColor,
                  ),
                )
              : null,
          suffixIconConstraints: const BoxConstraints(
            minWidth: 36,
            minHeight: 36,
          ),
          filled: true,
          fillColor: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : Colors.black.withValues(alpha: 0.05),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: CategoryChips(
          selected: selectedCategory,
          onSelected: (cat) =>
              ref.read(newsControllerProvider.notifier).setCategory(cat),
        ),
      ),
    );
  }
}
