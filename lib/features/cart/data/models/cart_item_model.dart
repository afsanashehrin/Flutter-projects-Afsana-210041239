// lib/features/cart/data/models/cart_item_model.dart
class CartItemModel {
  final String id;
  final String productId;
  final String name;
  final double price;
  final String imageUrl;
  int quantity;
  final String? description;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
    this.description,
  });

  double get totalPrice => price * quantity;

  CartItemModel copyWith({
    int? quantity,
  }) {
    return CartItemModel(
      id: id,
      productId: productId,
      name: name,
      price: price,
      imageUrl: imageUrl,
      quantity: quantity ?? this.quantity,
      description: description,
    );
  }

  // Add toJson method for OrderModel
  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'name': name,
      'price': price,
      'image_url': imageUrl,
      'quantity': quantity,
      'description': description,
    };
  }

  // Add fromJson method for OrderModel
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
      productId: json['product_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['image_url']?.toString() ?? '',
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      description: json['description']?.toString(),
    );
  }
}