// lib/features/home/data/models/product_model.dart
class ProductModel {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String? description;
  final String? collectionId;
  final DateTime? dateAdded; // Changed from createdAt to dateAdded
  final bool? isOnSale;
  final double? originalPrice;
  final String? discount;
  final String? category;
  final int stock;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.description,
    this.collectionId,
    this.dateAdded, // Changed from createdAt
    this.isOnSale,
    this.originalPrice,
    this.discount,
    this.category,
    required this.stock,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
  // CRITICAL DEBUG: Check what JSON we're receiving
  print('=== PRODUCT MODEL FROM JSON ===');
  print('Name: ${json['name']}');
  print('Raw image_url value: ${json['image_url']}');
  print('Raw image_url type: ${json['image_url']?.runtimeType}');
  
  final imageUrl = json['image_url']?.toString() ?? '';
  print('Processed imageUrl: "$imageUrl"');
  print('Processed imageUrl length: ${imageUrl.length}');
  print('==============================');
  
  return ProductModel(
    id: json['id']?.toString() ?? '',
    name: json['name']?.toString() ?? 'Unknown Product',
    price: (json['price'] as num?)?.toDouble() ?? 0.0,
    imageUrl: imageUrl, // This should be your real URLs
    description: json['description']?.toString(),
    collectionId: json['collection_id']?.toString(),
    dateAdded: json['date_added'] != null
        ? DateTime.parse(json['date_added'])
        : null,
    isOnSale: json['is_on_sale'] as bool? ?? false,
    originalPrice: (json['original_price'] as num?)?.toDouble(),
    discount: json['discount']?.toString(),
    category: json['category']?.toString(),
    stock: (json['stock'] as num?)?.toInt() ?? 0,
  );
}
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image_url': imageUrl,
      'description': description,
      'collection_id': collectionId,
      'date_added': dateAdded?.toIso8601String(), // Changed from created_at
      'is_on_sale': isOnSale,
      'original_price': originalPrice,
      'discount': discount,
      'category': category,
      'stock': stock,
    };
  }
}