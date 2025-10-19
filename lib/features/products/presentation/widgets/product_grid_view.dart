// lib/features/products/presentation/widgets/product_grid_view.dart
import 'package:flutter/material.dart';
import '../../../../features/home/data/models/product_model.dart';
import '../../../../features/home/presentation/widgets/product_card.dart';

class ProductGridView extends StatefulWidget {
  final List<ProductModel> products;
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const ProductGridView({
    super.key,
    required this.products,
    this.currentPage = 1,
    this.totalPages = 3,
    required this.onPageChanged,
  });

  @override
  State<ProductGridView> createState() => _ProductGridViewState();
}

class _ProductGridViewState extends State<ProductGridView> {
  int _gridColumns = 4;
  String _sortBy = 'Featured';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownButton<String>(
                value: _sortBy,
                items: const [
                  DropdownMenuItem(value: 'Featured', child: Text('Featured')),
                  DropdownMenuItem(value: 'Price: Low to High', child: Text('Price: Low to High')),
                  DropdownMenuItem(value: 'Price: High to Low', child: Text('Price: High to Low')),
                  DropdownMenuItem(value: 'Newest', child: Text('Newest')),
                  DropdownMenuItem(value: 'Best Selling', child: Text('Best Selling')),
                ],
                onChanged: (value) {
                  setState(() => _sortBy = value!);
                },
              ),
              
              Row(
                children: [
                  _buildGridToggle(1, Icons.view_list),
                  _buildGridToggle(2, Icons.view_module),
                  _buildGridToggle(3, Icons.view_comfy),
                  _buildGridToggle(4, Icons.grid_view),
                  _buildGridToggle(5, Icons.grid_on),
                ],
              ),
            ],
          ),
        ),
        
        Padding(
          padding: const EdgeInsets.all(24),
          child: // In lib/features/products/presentation/widgets/product_grid_view.dart
// Update the GridView builder:
// In lib/features/products/presentation/widgets/product_grid_view.dart
// Update the GridView to use a smaller aspect ratio:
GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: _gridColumns,
    childAspectRatio: 0.60, // Reduced from 0.7 to prevent overflow
    crossAxisSpacing: 12, // Reduced spacing
    mainAxisSpacing: 12,
  ),
  itemCount: widget.products.length,
  itemBuilder: (context, index) {
    return ProductCard(product: widget.products[index]);
  },
),
        ),
        
        _buildPagination(),
        
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildGridToggle(int columns, IconData icon) {
    final isActive = _gridColumns == columns;
    return InkWell(
      onTap: () => setState(() => _gridColumns = columns),
      child: Container(
        padding: const EdgeInsets.all(8),
        margin: const EdgeInsets.only(left: 4),
        decoration: BoxDecoration(
          color: isActive ? Colors.orange : Colors.grey[200],
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isActive ? Colors.white : Colors.grey[600],
        ),
      ),
    );
  }

  Widget _buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 1; i <= widget.totalPages; i++)
          InkWell(
            onTap: () => widget.onPageChanged(i),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: widget.currentPage == i ? const Color.fromARGB(255, 185, 127, 40) : Colors.grey[200],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '$i',
                style: TextStyle(
                  color: widget.currentPage == i ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        InkWell(
          onTap: () {
            if (widget.currentPage < widget.totalPages) {
              widget.onPageChanged(widget.currentPage + 1);
            }
          },
          child: Container(
            margin: const EdgeInsets.only(left: 4),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text('»', style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }
}