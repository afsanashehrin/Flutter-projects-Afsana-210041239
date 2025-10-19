// lib/features/home/data/models/collection_model.dart
class CollectionModel {
  final String id;
  final String name;
  final int productCount;
  final String? imageUrl;
  final String? description;

  CollectionModel({
    required this.id,
    required this.name,
    required this.productCount,
    this.imageUrl,
    this.description,
  });

  // Add a method to create collection with dynamic count
  factory CollectionModel.fromJsonWithDynamicCount(
    Map<String, dynamic> json, 
    int actualProductCount
  ) {
    return CollectionModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown Collection',
      productCount: actualProductCount, // Use dynamic count instead of stored count
      imageUrl: json['image_url']?.toString(),
      description: json['description']?.toString(),
    );
  }

  factory CollectionModel.fromJson(Map<String, dynamic> json) {
    return CollectionModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown Collection',
      productCount: (json['product_count'] as num?)?.toInt() ?? 0,
      imageUrl: json['image_url']?.toString(),
      description: json['description']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'product_count': productCount,
      'image_url': imageUrl,
      'description': description,
    };
  }
}