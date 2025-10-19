// lib/features/checkout/providers/checkout_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/order_model.dart';
import '../data/repositories/order_repository.dart';

part 'checkout_provider.g.dart';

@riverpod
OrderRepository orderRepository(OrderRepositoryRef ref) {
  return OrderRepository();
}

@riverpod
class Checkout extends _$Checkout {
  @override
  OrderModel? build() {
    return null;
  }

  Future<OrderModel> placeOrder(OrderModel order) async {
    final repo = ref.read(orderRepositoryProvider);
    final createdOrder = await repo.createOrder(order);
    state = createdOrder;
    return createdOrder;
  }

  void clearOrder() {
    state = null;
  }
}