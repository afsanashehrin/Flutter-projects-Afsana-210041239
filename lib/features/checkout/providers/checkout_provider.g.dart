// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$orderRepositoryHash() => r'9253d73f04ce8fb2e624da9bd81ad25a644540cd';

/// See also [orderRepository].
@ProviderFor(orderRepository)
final orderRepositoryProvider = AutoDisposeProvider<OrderRepository>.internal(
  orderRepository,
  name: r'orderRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef OrderRepositoryRef = AutoDisposeProviderRef<OrderRepository>;
String _$checkoutHash() => r'398b4908c3754e6aeb0ab259908df368522d2d0b';

/// See also [Checkout].
@ProviderFor(Checkout)
final checkoutProvider =
    AutoDisposeNotifierProvider<Checkout, OrderModel?>.internal(
  Checkout.new,
  name: r'checkoutProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$checkoutHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Checkout = AutoDisposeNotifier<OrderModel?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
