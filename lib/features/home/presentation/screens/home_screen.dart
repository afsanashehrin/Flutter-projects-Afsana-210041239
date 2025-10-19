// lib/features/home/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_bar_widget.dart';
import '../../../../shared/widgets/navigation_menu.dart';
import '../../providers/product_provider.dart';
import '../../data/repositories/product_repository.dart';

import '../widgets/hero_banner.dart';
import '../widgets/product_card.dart';
import '../widgets/collection_card.dart';
import '../widgets/app_footer.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

// In your home screen initState or provider
@override

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use the generated providers
    final productsAsync = ref.watch(productsProvider);
    final collectionsAsync = ref.watch(collectionsProvider);
    final debugAsync = ref.watch(debugTestProvider);
    // Debug output
    debugAsync.when(
      data: (message) => print('🧪 DEBUG TEST: $message'),
      loading: () => print('🧪 DEBUG TEST: Loading...'),
      error: (error, stack) => print('🧪 DEBUG TEST ERROR: $error'),
    );

    productsAsync.when(
      data: (products) {
        print('🎯 HOME SCREEN - Products loaded: ${products.length} items');
        for (var product in products.take(3)) {
          print('   - ${product.name}: Tk ${product.price} | Image: ${product.imageUrl}');
        }
      },
      loading: () => print('🔄 HOME SCREEN - Loading products...'),
      error: (error, stack) => print('❌ HOME SCREEN - Products error: $error'),
    );

    collectionsAsync.when(
      data: (collections) {
        print('🎯 HOME SCREEN - Collections loaded: ${collections.length} items');
        for (var collection in collections.take(3)) {
          print('   - ${collection.name}: ${collection.productCount} products');
        }
      },
      loading: () => print('🔄 HOME SCREEN - Loading collections...'),
      error: (error, stack) => print('❌ HOME SCREEN - Collections error: $error'),
    );

    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const NavigationMenu(),
            const HeroBanner(),
            const SizedBox(height: 40),
            
            // Products Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                children: [
                  const Text(
                    'ALL PRODUCTS',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  productsAsync.when(
                    data: (products) {
                      if (products.isEmpty) {
                        return _buildNoProductsMessage(ref);
                      }
                      
                      return Column(
                        children: [
                          // Debug info - temporary
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.only(bottom: 20),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.blue[100]!),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.info, color: Colors.blue[700]),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Database Status: ${products.length} products found',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue[700],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                if (products.isNotEmpty) ...[
                                  Text(
                                    'First product: "${products.first.name}" - Tk ${products.first.price}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  Text(
                                    'Image URL: ${products.first.imageUrl}',
                                    style: const TextStyle(fontSize: 10),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ],
                            ),
                          ),
                          
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final crossAxisCount = constraints.maxWidth > 1200 ? 5 : 
                                                   constraints.maxWidth > 900 ? 4 :
                                                   constraints.maxWidth > 700 ? 3 :
                                                   constraints.maxWidth > 500 ? 2 : 1;
                              
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  childAspectRatio: 0.7,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                ),
                                itemCount: products.length,
                                itemBuilder: (context, index) {
                                  return ProductCard(product: products[index]);
                                },
                              );
                            },
                          ),
                        ],
                      );
                    },
                    loading: () => _buildLoadingSection('products'),
                    error: (error, stack) => _buildErrorSection('products', error, ref),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 60),
            
            // Collections Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                children: [
                  const Text(
                    'COLLECTIONS',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  collectionsAsync.when(
                    data: (collections) {
                      if (collections.isEmpty) {
                        return _buildNoCollectionsMessage();
                      }
                      
                      return Column(
                        children: [
                          // Debug info - temporary
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.only(bottom: 20),
                            decoration: BoxDecoration(
                              color: Colors.green[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.green[100]!),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.collections, color: Colors.green[700]),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Database Status: ${collections.length} collections found',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green[700],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                if (collections.isNotEmpty) ...[
                                  Text(
                                    'First collection: "${collections.first.name}" - ${collections.first.productCount} products',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final crossAxisCount = constraints.maxWidth > 1000 ? 4 : 
                                                   constraints.maxWidth > 800 ? 3 :
                                                   constraints.maxWidth > 600 ? 2 : 1;
                              
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: crossAxisCount,
                                  childAspectRatio: 0.9,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                ),
                                itemCount: collections.length,
                                itemBuilder: (context, index) {
                                  return CollectionCard(collection: collections[index]);
                                },
                              );
                            },
                          ),
                        ],
                      );
                    },
                    loading: () => _buildLoadingSection('collections'),
                    error: (error, stack) => _buildErrorSection('collections', error, ref),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 60),
            
            // Footer
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: AppFooter(),
            ),
          ],
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/settings'),
        backgroundColor: Colors.orange,
        child: const Icon(Icons.settings, color: Colors.white),
      ),
    );
  }

  Widget _buildNoProductsMessage(WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.inventory_2, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 20),
          const Text(
            'No Products Available',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Your product database is currently empty.\n\n'
            'Please add products to your Supabase database to see them here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              ref.invalidate(productsProvider);
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Refresh Data'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoCollectionsMessage() {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.collections, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 20),
          const Text(
            'No Collections Available',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Your collections database is currently empty.\n\n'
            'Collections will be created automatically when you add products.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingSection(String section) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                section == 'products' ? Colors.orange : Colors.green,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Loading $section...',
              style: TextStyle(
                fontSize: 16,
                color: section == 'products' ? Colors.orange : Colors.green,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Fetching data from Supabase database',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorSection(String section, Object error, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[700],
            ),
            const SizedBox(height: 16),
            Text(
              'Error Loading $section',
              style: TextStyle(
                fontSize: 18,
                color: Colors.red[700],
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.red[700],
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                if (section == 'products') {
                  ref.invalidate(productsProvider);
                } else {
                  ref.invalidate(collectionsProvider);
                }
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}