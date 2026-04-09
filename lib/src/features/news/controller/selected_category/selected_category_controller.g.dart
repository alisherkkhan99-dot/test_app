// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_category_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedCategory)
final selectedCategoryProvider = SelectedCategoryProvider._();

final class SelectedCategoryProvider
    extends $NotifierProvider<SelectedCategory, NewsCategory?> {
  SelectedCategoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCategoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCategoryHash();

  @$internal
  @override
  SelectedCategory create() => SelectedCategory();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NewsCategory? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NewsCategory?>(value),
    );
  }
}

String _$selectedCategoryHash() => r'848077e39e14beae5bbda620f482d40b7acf73bf';

abstract class _$SelectedCategory extends $Notifier<NewsCategory?> {
  NewsCategory? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<NewsCategory?, NewsCategory?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NewsCategory?, NewsCategory?>,
              NewsCategory?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
