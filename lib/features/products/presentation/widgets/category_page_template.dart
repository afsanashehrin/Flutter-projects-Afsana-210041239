// lib/features/products/presentation/widgets/category_page_template.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/navigation_menu.dart';
import '../../../../features/home/data/models/product_model.dart';
import '../../../../features/home/presentation/widgets/app_footer.dart';
import '../../providers/category_provider.dart'; // ADD THIS IMPORT
import '../../../home/providers/product_provider.dart'; // ADD THIS IMPORT

import 'filter_sidebar.dart';
import 'product_grid_view.dart';

class CategoryPageTemplate extends ConsumerStatefulWidget {
  final String title;
  final String category;
  final List<String> filterCategories;

  const CategoryPageTemplate({
    super.key,
    required this.title,
    required this.category,
    required this.filterCategories,
  });

  @override
  ConsumerState<CategoryPageTemplate> createState() => _CategoryPageTemplateState();
}

class _CategoryPageTemplateState extends ConsumerState<CategoryPageTemplate> {
  Map<String, dynamic> _currentFilters = {};
  int _currentPage = 1;

  // REMOVE: _filteredProducts and _loadProducts() - we'll use Riverpod instead

  void _onFilterChanged(Map<String, dynamic> filters) {
    setState(() {
      _currentFilters = filters;
    });
  }

  void _onPageChanged(int page) {
    setState(() => _currentPage = page);
  }

  // REMOVE: _getMockProductsForCategory() entirely - we don't need mock data

  @override
  Widget build(BuildContext context) {
    // Use Riverpod to get REAL products
    final productsAsync = ref.watch(productsProvider);
    
    // Filter products by category
    final categoryProducts = productsAsync.when(
      loading: () => <ProductModel>[],
      error: (error, stack) {
        print('❌ Error loading products: $error');
        return <ProductModel>[];
      },
      data: (allProducts) {
        // Filter products by the current category
        return allProducts.where((product) {
          return product.category?.toLowerCase() == widget.category.toLowerCase() ||
                 product.collectionId?.toLowerCase() == widget.category.toLowerCase() ||
                 product.name.toLowerCase().contains(widget.category.toLowerCase());
        }).toList();
      },
    );

    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const NavigationMenu(),
            
            // Hero Banner for Category
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange[400]!, Colors.orange[600]!],
                ),
              ),
              child: Column(
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Discover our premium ${widget.category} collection',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            
            // Main Content
            Container(
              constraints: const BoxConstraints(maxWidth: 1200),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filters Sidebar
                  SizedBox(
                    width: 280,
                    child: FilterSidebar(
                      onFilterChanged: _onFilterChanged,
                      categories: widget.filterCategories,
                    ),
                  ),
                  
                  const SizedBox(width: 24),
                  
                  // Products Grid - Show loading/error states
                  Expanded(
                    child: productsAsync.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (error, stack) => Center(
                        child: Text('Error loading products: $error'),
                      ),
                      data: (allProducts) {
                        // Filter products for this category
                        final filteredProducts = allProducts.where((product) {
                          return product.category?.toLowerCase() == widget.category.toLowerCase() ||
                                 product.collectionId?.toLowerCase() == widget.category.toLowerCase() ||
                                 product.name.toLowerCase().contains(widget.category.toLowerCase());
                        }).toList();

                        print('🟢 REAL PRODUCTS for ${widget.category}: ${filteredProducts.length} items');
                        if (filteredProducts.isNotEmpty) {
                          print('🖼️ First product image: ${filteredProducts.first.imageUrl}');
                        }

                        return ProductGridView(
                          products: filteredProducts,
                          currentPage: _currentPage,
                          totalPages: 3,
                          onPageChanged: _onPageChanged,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}