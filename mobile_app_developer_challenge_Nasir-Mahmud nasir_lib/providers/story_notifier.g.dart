// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(StoryNotifier)
final storyProvider = StoryNotifierProvider._();

final class StoryNotifierProvider
    extends $NotifierProvider<StoryNotifier, StoryState> {
  StoryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storyNotifierHash();

  @$internal
  @override
  StoryNotifier create() => StoryNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoryState>(value),
    );
  }
}

String _$storyNotifierHash() => r'04ab13d01e54dd9589029ef4a99533deaace7071';

abstract class _$StoryNotifier extends $Notifier<StoryState> {
  StoryState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StoryState, StoryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StoryState, StoryState>,
              StoryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
