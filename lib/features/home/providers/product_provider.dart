// lib/features/home/providers/product_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/product_model.dart';
import '../data/models/collection_model.dart';
import '../data/repositories/product_repository.dart';
import '../../cart/data/repositories/cart_repository.dart';


part 'product_provider.g.dart';

/// Product repository provider
@riverpod
ProductRepository productRepository(ProductRepositoryRef ref) {
  return ProductRepository();
}
@riverpod
CartRepository cartRepository(CartRepositoryRef ref) {
  return CartRepository();
}
/// Products provider
@riverpod
Future<List<ProductModel>> products(ProductsRef ref) async {
  final repository = ref.read(productRepositoryProvider);
  final products = await repository.getProducts();
  
  // CRITICAL DEBUG: Check what images we're getting
  print('🟢 PROVIDER DEBUG - PRODUCT IMAGES:');
  for (var i = 0; i < products.length; i++) {
    final product = products[i];
    print('   ${i+1}. ${product.name}');
    print('      Image URL: "${product.imageUrl}"');
    print('      URL Length: ${product.imageUrl.length}');
    print('      Is Placeholder: ${product.imageUrl.contains("via.placeholder.com")}');
    print('      Is Real URL: ${product.imageUrl.contains("ghorenbaraz.com")}');
  }
  
  return products;
}

/// Collections provider  
@riverpod
Future<List<CollectionModel>> collections(CollectionsRef ref) async {
  final repository = ref.read(productRepositoryProvider);
  return await repository.getCollections();
}

/// Products by collection provider
@riverpod
Future<List<ProductModel>> productsByCollection(ProductsByCollectionRef ref, String collectionId) async {
  final repository = ref.read(productRepositoryProvider);
  return await repository.getProductsByCollection(collectionId);
}

/// Debug provider to test connection
@riverpod
Future<String> debugTest(DebugTestRef ref) async {
  print('🧪 DEBUG: Testing if providers are working...');
  try {
    final repository = ref.read(productRepositoryProvider);
    final products = await repository.getProducts();
    final collections = await repository.getCollections();
    return 'Products: ${products.length}, Collections: ${collections.length}';
  } catch (e) {
    return 'Error: $e';
  }
}