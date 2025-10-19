// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productRepositoryHash() => r'1143e6a957468f07814b030b8e53d8ea1ddb037b';

/// Product repository provider
///
/// Copied from [productRepository].
@ProviderFor(productRepository)
final productRepositoryProvider =
    AutoDisposeProvider<ProductRepository>.internal(
  productRepository,
  name: r'productRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$productRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProductRepositoryRef = AutoDisposeProviderRef<ProductRepository>;
String _$cartRepositoryHash() => r'b28615442f9cdf5a3ee149f4a1c2552ef9b49319';

/// See also [cartRepository].
@ProviderFor(cartRepository)
final cartRepositoryProvider = AutoDisposeProvider<CartRepository>.internal(
  cartRepository,
  name: r'cartRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$cartRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CartRepositoryRef = AutoDisposeProviderRef<CartRepository>;
String _$productsHash() => r'2b4540dcfadc864101f283d2285c87c4034cd4bd';

/// Products provider
///
/// Copied from [products].
@ProviderFor(products)
final productsProvider = AutoDisposeFutureProvider<List<ProductModel>>.internal(
  products,
  name: r'productsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$productsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProductsRef = AutoDisposeFutureProviderRef<List<ProductModel>>;
String _$collectionsHash() => r'ba618db4a391d46e1ca45338b892f4847691909a';

/// Collections provider
///
/// Copied from [collections].
@ProviderFor(collections)
final collectionsProvider =
    AutoDisposeFutureProvider<List<CollectionModel>>.internal(
  collections,
  name: r'collectionsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$collectionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CollectionsRef = AutoDisposeFutureProviderRef<List<CollectionModel>>;
String _$productsByCollectionHash() =>
    r'bafc26b5f1974d0e6c3c7d0db5ac25915bdd8cca';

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

/// Products by collection provider
///
/// Copied from [productsByCollection].
@ProviderFor(productsByCollection)
const productsByCollectionProvider = ProductsByCollectionFamily();

/// Products by collection provider
///
/// Copied from [productsByCollection].
class ProductsByCollectionFamily
    extends Family<AsyncValue<List<ProductModel>>> {
  /// Products by collection provider
  ///
  /// Copied from [productsByCollection].
  const ProductsByCollectionFamily();

  /// Products by collection provider
  ///
  /// Copied from [productsByCollection].
  ProductsByCollectionProvider call(
    String collectionId,
  ) {
    return ProductsByCollectionProvider(
      collectionId,
    );
  }

  @override
  ProductsByCollectionProvider getProviderOverride(
    covariant ProductsByCollectionProvider provider,
  ) {
    return call(
      provider.collectionId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'productsByCollectionProvider';
}

/// Products by collection provider
///
/// Copied from [productsByCollection].
class ProductsByCollectionProvider
    extends AutoDisposeFutureProvider<List<ProductModel>> {
  /// Products by collection provider
  ///
  /// Copied from [productsByCollection].
  ProductsByCollectionProvider(
    String collectionId,
  ) : this._internal(
          (ref) => productsByCollection(
            ref as ProductsByCollectionRef,
            collectionId,
          ),
          from: productsByCollectionProvider,
          name: r'productsByCollectionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$productsByCollectionHash,
          dependencies: ProductsByCollectionFamily._dependencies,
          allTransitiveDependencies:
              ProductsByCollectionFamily._allTransitiveDependencies,
          collectionId: collectionId,
        );

  ProductsByCollectionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.collectionId,
  }) : super.internal();

  final String collectionId;

  @override
  Override overrideWith(
    FutureOr<List<ProductModel>> Function(ProductsByCollectionRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ProductsByCollectionProvider._internal(
        (ref) => create(ref as ProductsByCollectionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        collectionId: collectionId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ProductModel>> createElement() {
    return _ProductsByCollectionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ProductsByCollectionProvider &&
        other.collectionId == collectionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, collectionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ProductsByCollectionRef
    on AutoDisposeFutureProviderRef<List<ProductModel>> {
  /// The parameter `collectionId` of this provider.
  String get collectionId;
}

class _ProductsByCollectionProviderElement
    extends AutoDisposeFutureProviderElement<List<ProductModel>>
    with ProductsByCollectionRef {
  _ProductsByCollectionProviderElement(super.provider);

  @override
  String get collectionId =>
      (origin as ProductsByCollectionProvider).collectionId;
}

String _$debugTestHash() => r'857dc81a8b21f8b70527432f706180e9ce020f25';

/// Debug provider to test connection
///
/// Copied from [debugTest].
@ProviderFor(debugTest)
final debugTestProvider = AutoDisposeFutureProvider<String>.internal(
  debugTest,
  name: r'debugTestProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$debugTestHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DebugTestRef = AutoDisposeFutureProviderRef<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
