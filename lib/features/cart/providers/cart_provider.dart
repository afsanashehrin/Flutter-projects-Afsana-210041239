// lib/features/cart/providers/cart_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/cart_item_model.dart';
import '../data/repositories/cart_repository.dart';
import '../../home/data/models/product_model.dart';

// Make sure this is a StateNotifierProvider, not a FutureProvider or other type
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItemModel>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<CartItemModel>> {
  final CartRepository _repository = CartRepository();

  CartNotifier() : super([]) {
    _loadCart();
  }

  Future<void> _loadCart() async {
    try {
      print('🔄 CART PROVIDER - Loading cart...');
      final items = await _repository.getCartItems();
      print('   Loaded ${items.length} items from storage');
      state = items;
    } catch (e) {
      print('❌ CART PROVIDER LOAD ERROR: $e');
      state = [];
    }
  }

  Future<void> addItem(ProductModel product) async {
    try {
      print('🛒 CART PROVIDER - Adding: ${product.name}');
      print('   Current state: ${state.length} items');
      
      final updatedItems = await _repository.addToCart(product);
      print('   Repository returned: ${updatedItems.length} items');
      
      state = updatedItems; // This triggers UI updates
      print('✅ CART PROVIDER - State updated to: ${state.length} items');
      
    } catch (e) {
      print('❌ CART PROVIDER ADD ERROR: $e');
    }
  }

  Future<void> removeItem(String productId) async {
    try {
      final updatedItems = await _repository.removeFromCart(productId);
      state = updatedItems;
    } catch (e) {
      print('❌ CART PROVIDER REMOVE ERROR: $e');
    }
  }

  Future<void> updateQuantity(String productId, int quantity) async {
    try {
      final updatedItems = await _repository.updateQuantity(productId, quantity);
      state = updatedItems;
    } catch (e) {
      print('❌ CART PROVIDER UPDATE ERROR: $e');
    }
  }

  Future<void> clearCart() async {
    try {
      await _repository.clearCart();
      state = [];
    } catch (e) {
      print('❌ CART PROVIDER CLEAR ERROR: $e');
    }
  }

  double getSubtotal() => _repository.calculateSubtotal(state);
  double getTax() => _repository.calculateTax(getSubtotal());
  double getShipping() => _repository.calculateShipping(getSubtotal());
  double getTotal() => _repository.calculateTotal(state);
}