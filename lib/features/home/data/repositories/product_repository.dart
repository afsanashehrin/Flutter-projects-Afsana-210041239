// lib/features/home/data/repositories/product_repository.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/product_model.dart';
import '../models/collection_model.dart';

class ProductRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<ProductModel>> getProducts() async {
  try {
    print('🔍 REPOSITORY: Fetching products from Supabase...');
    
    final response = await _supabase
        .from('products')
        .select('*')
        .order('date_added', ascending: false);
    
    print('✅ PRODUCTS QUERY SUCCESS: ${response.length} items');
    
    // CRITICAL DEBUG: Check what's ACTUALLY in the database
    print('🟢 ACTUAL DATABASE IMAGE URLs:');
    for (var i = 0; i < response.length; i++) {
      var product = response[i];
      print('   ${i+1}. ${product['name']}');
      print('      image_url: "${product['image_url']}"');
      print('      Type: ${product['image_url']?.runtimeType}');
      print('      Is null: ${product['image_url'] == null}');
      print('      Is empty: ${product['image_url']?.toString().isEmpty}');
    }
    
    if (response.isEmpty) {
      return [];
    }
    
    final products = (response as List)
        .map((json) => ProductModel.fromJson(json))
        .toList();
        
    print('✅ REPOSITORY: Successfully parsed ${products.length} products');
    return products;
  } catch (e, stack) {
    print('❌ REPOSITORY PRODUCTS ERROR: $e');
    print('📋 Stack: $stack');
    rethrow;
  }
}

  Future<List<CollectionModel>> getCollections() async {
    try {
      print('🔍 REPOSITORY: Fetching collections from Supabase...');
      
      final response = await _supabase
          .from('collections')
          .select('*')
          .order('name', ascending: false);
      
      print('✅ COLLECTIONS QUERY SUCCESS: ${response.length} items');
      
      if (response.isEmpty) {
        return [];
      }
      
      // Enhance collections with product data and filter out empty ones
      final enhancedCollections = await Future.wait(
        (response as List).map((collectionJson) async {
          final collectionId = collectionJson['id'].toString();
          
          // Count products in this collection
          final productsCount = await _supabase
              .from('products')
              .select('id')
              .eq('collection_id', collectionId);
          
          final actualProductCount = productsCount.length;
          
          // Skip collections with no products
          if (actualProductCount == 0) {
            return null;
          }
          
          // Get first product in this collection for the image
          final productsResponse = await _supabase
              .from('products')
              .select('image_url')
              .eq('collection_id', collectionId)
              .limit(1);
          
          final collectionImageUrl = productsResponse.isNotEmpty 
              ? productsResponse[0]['image_url']?.toString()
              : null;
          
          print('   - ${collectionJson['name']}: $actualProductCount products, Has Image: ${collectionImageUrl != null}');
          
          return CollectionModel(
            id: collectionId,
            name: collectionJson['name']?.toString() ?? 'Unknown Collection',
            productCount: actualProductCount,
            imageUrl: collectionImageUrl,
            description: collectionJson['description']?.toString(),
          );
        })
      );
      
      // Remove null values (collections with no products)
      final filteredCollections = enhancedCollections.where((c) => c != null).cast<CollectionModel>().toList();
      
      print('✅ REPOSITORY: Successfully parsed ${filteredCollections.length} collections (filtered from ${response.length})');
      return filteredCollections;
    } catch (e, stack) {
      print('❌ REPOSITORY COLLECTIONS ERROR: $e');
      print('📋 Stack: $stack');
      rethrow;
    }
  }

  Future<List<ProductModel>> getProductsByCollection(String collectionId) async {
    try {
      print('🔍 REPOSITORY: Fetching products for collection $collectionId...');
      
      final response = await _supabase
          .from('products')
          .select('*')
          .eq('collection_id', collectionId)
          .order('date_added', ascending: false);
      
      print('📦 REPOSITORY COLLECTION PRODUCTS: ${response.length} items');
      
      if (response == null) return [];
      
      return (response as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } catch (e, stack) {
      print('❌ REPOSITORY COLLECTION PRODUCTS ERROR: $e');
      print('📋 Stack: $stack');
      rethrow;
    }
  }

  // ADD THIS DEBUG METHOD (CORRECTED):
  Future<void> debugProductImages() async {
    try {
      print('🔍 DEBUG: Checking product images in database...');
      
      final response = await _supabase
          .from('products')
          .select('id, name, image_url')
          .order('name');
      
      print('📊 TOTAL PRODUCTS: ${response.length}');
      
      for (var product in response) {
        print('┌─── PRODUCT ───');
        print('│ Name: ${product['name']}');
        print('│ Image URL: "${product['image_url']}"');
        print('│ Has Image: ${product['image_url'] != null && product['image_url'].toString().isNotEmpty}');
        print('│ URL Type: ${product['image_url']?.runtimeType}');
        print('└───────────────');
      }
      
    } catch (e) {
      print('❌ DEBUG ERROR: $e');
    }
  }
} // END OF CLASS - MAKE SURE THIS BRACE IS THERE