// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$storyNotifierHash() => r'23077d209de049c16c52ff39bd4b46d5e10b8c22';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$StoryNotifier
    extends BuildlessAutoDisposeAsyncNotifier<List<Story>> {
  late final String category;

  FutureOr<List<Story>> build(String category);
}

/// See also [StoryNotifier].
@ProviderFor(StoryNotifier)
const storyNotifierProvider = StoryNotifierFamily();

/// See also [StoryNotifier].
class StoryNotifierFamily extends Family<AsyncValue<List<Story>>> {
  /// See also [StoryNotifier].
  const StoryNotifierFamily();

  /// See also [StoryNotifier].
  StoryNotifierProvider call(String category) {
    return StoryNotifierProvider(category);
  }

  @override
  StoryNotifierProvider getProviderOverride(
    covariant StoryNotifierProvider provider,
  ) {
    return call(provider.category);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'storyNotifierProvider';
}

/// See also [StoryNotifier].
class StoryNotifierProvider
    extends AutoDisposeAsyncNotifierProviderImpl<StoryNotifier, List<Story>> {
  /// See also [StoryNotifier].
  StoryNotifierProvider(String category)
    : this._internal(
        () => StoryNotifier()..category = category,
        from: storyNotifierProvider,
        name: r'storyNotifierProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$storyNotifierHash,
        dependencies: StoryNotifierFamily._dependencies,
        allTransitiveDependencies:
            StoryNotifierFamily._allTransitiveDependencies,
        category: category,
      );

  StoryNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.category,
  }) : super.internal();

  final String category;

  @override
  FutureOr<List<Story>> runNotifierBuild(covariant StoryNotifier notifier) {
    return notifier.build(category);
  }

  @override
  Override overrideWith(StoryNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: StoryNotifierProvider._internal(
        () => create()..category = category,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        category: category,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<StoryNotifier, List<Story>>
  createElement() {
    return _StoryNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StoryNotifierProvider && other.category == category;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, category.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StoryNotifierRef on AutoDisposeAsyncNotifierProviderRef<List<Story>> {
  /// The parameter `category` of this provider.
  String get category;
}

class _StoryNotifierProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<StoryNotifier, List<Story>>
    with StoryNotifierRef {
  _StoryNotifierProviderElement(super.provider);

  @override
  String get category => (origin as StoryNotifierProvider).category;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
