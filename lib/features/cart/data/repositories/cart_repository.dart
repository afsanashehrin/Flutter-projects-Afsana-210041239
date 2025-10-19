import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item_model.dart';
import '../../../home/data/models/product_model.dart';

class CartRepository {
  static const String _cartKey = 'shopping_cart';

  Future<List<CartItemModel>> getCartItems() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final String? cartJson = prefs.getString(_cartKey);
    
    if (cartJson == null) {
      print('💾 REPOSITORY - No cart data found (returning empty list)');
      return [];
    }
    
    final List<dynamic> cartList = json.decode(cartJson);
    final items = cartList.map((item) => CartItemModel.fromJson(item)).toList();
    
    print('💾 REPOSITORY - Loaded ${items.length} items from storage');
    return items;
  } catch (e) {
    print('❌ REPOSITORY LOAD ERROR: $e');
    return [];
  }
}

  Future<void> saveCartItems(List<CartItemModel> items) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = json.encode(items.map((item) => item.toJson()).toList());
    await prefs.setString(_cartKey, cartJson);
    print('💾 REPOSITORY - Saved ${items.length} items to SharedPreferences');
  } catch (e) {
    print('❌ REPOSITORY SAVE ERROR: $e');
    throw Exception('Failed to save cart: $e');
  }
}

  Future<List<CartItemModel>> addToCart(ProductModel product) async {
  print('💾 REPOSITORY - Adding to cart: ${product.name}');
  
  final items = await getCartItems();
  print('   Current items in storage: ${items.length}');
  
  final existingIndex = items.indexWhere((item) => item.productId == product.id);
  
  if (existingIndex != -1) {
    final existingItem = items[existingIndex];
    final updatedItem = existingItem.copyWith(quantity: existingItem.quantity + 1);
    items[existingIndex] = updatedItem;
    print('   Updated quantity for existing item: ${updatedItem.quantity}');
  } else {
    final newItem = CartItemModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      productId: product.id,
      name: product.name,
      price: product.price,
      imageUrl: product.imageUrl,
      quantity: 1,
      description: product.description,
    );
    items.add(newItem);
    print('   Added new item to cart');
  }
  
  await saveCartItems(items);
  print('   Saved ${items.length} items to storage');
  
  // Verify the save worked
  final verifyItems = await getCartItems();
  print('   Verified storage has: ${verifyItems.length} items');
  
  return items;
}

  Future<List<CartItemModel>> removeFromCart(String productId) async {
    final items = await getCartItems();
    items.removeWhere((item) => item.productId == productId);
    await saveCartItems(items);
    print('🗑️ Removed item $productId from cart');
    return items;
  }

  Future<List<CartItemModel>> updateQuantity(String productId, int quantity) async {
    final items = await getCartItems();
    final index = items.indexWhere((item) => item.productId == productId);
    
    if (index != -1) {
      if (quantity <= 0) {
        items.removeAt(index);
      } else {
        final updatedItem = items[index].copyWith(quantity: quantity);
        items[index] = updatedItem;
      }
      await saveCartItems(items);
    }
    
    return items;
  }

  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
    print('🧹 Cart cleared');
  }

  Future<int> getCartCount() async {
    final items = await getCartItems();
    int total = 0;
    for (final item in items) {
      total += item.quantity;
    }
    return total;
  }

  double calculateSubtotal(List<CartItemModel> items) {
    double total = 0.0;
    for (final item in items) {
      total += item.totalPrice;
    }
    return total;
  }

  double calculateTax(double subtotal) {
    return subtotal * 0.05; // 5% tax
  }

  double calculateShipping(double subtotal) {
    if (subtotal >= 500) return 0.0; // Free shipping over 500 Tk
    return 50.0; // 50 Tk shipping
  }

  double calculateTotal(List<CartItemModel> items) {
    final subtotal = calculateSubtotal(items);
    final tax = calculateTax(subtotal);
    final shipping = calculateShipping(subtotal);
    return subtotal + tax + shipping;
  }
}