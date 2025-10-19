// lib/features/products/presentation/widgets/filter_sidebar.dart
import 'package:flutter/material.dart';

class FilterSidebar extends StatefulWidget {
  final Function(Map<String, dynamic>) onFilterChanged;
  final List<String> categories;

  const FilterSidebar({
    super.key,
    required this.onFilterChanged,
    required this.categories,
  });

  @override
  State<FilterSidebar> createState() => _FilterSidebarState();
}

class _FilterSidebarState extends State<FilterSidebar> {
  bool _collectionsExpanded = true;
  bool _availabilityExpanded = true;
  bool _priceExpanded = true;
  
  String? _selectedCategory;
  bool _inStockOnly = false;
  bool _outOfStockOnly = false;
  double _minPrice = 0;
  double _maxPrice = 5000;
  RangeValues _priceRange = const RangeValues(0, 5000);

  void _applyFilters() {
    widget.onFilterChanged({
      'category': _selectedCategory,
      'inStock': _inStockOnly,
      'outOfStock': _outOfStockOnly,
      'minPrice': _priceRange.start,
      'maxPrice': _priceRange.end,
    });
  }

  void _clearFilters() {
    setState(() {
      _selectedCategory = null;
      _inStockOnly = false;
      _outOfStockOnly = false;
      _priceRange = RangeValues(_minPrice, _maxPrice);
    });
    _applyFilters();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Filters',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          
          _buildExpandableSection(
            title: 'Collections',
            isExpanded: _collectionsExpanded,
            onToggle: () {
              setState(() => _collectionsExpanded = !_collectionsExpanded);
            },
            child: Column(
              children: widget.categories.map((category) {
                final isSelected = _selectedCategory == category;
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedCategory = isSelected ? null : category;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        if (isSelected)
                          const Icon(Icons.arrow_right, color: Color.fromARGB(255, 209, 150, 61)),
                        Text(
                          category,
                          style: TextStyle(
                            fontSize: 14,
                            color: isSelected ? Colors.orange : Colors.grey[700],
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          
          const Divider(height: 32),
          
          _buildExpandableSection(
            title: 'Availability',
            isExpanded: _availabilityExpanded,
            onToggle: () {
              setState(() => _availabilityExpanded = !_availabilityExpanded);
            },
            child: Column(
              children: [
                CheckboxListTile(
                  title: const Text('In stock (31)'),
                  value: _inStockOnly,
                  onChanged: (value) {
                    setState(() => _inStockOnly = value ?? false);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
                CheckboxListTile(
                  title: const Text('Out of stock (0)'),
                  value: _outOfStockOnly,
                  onChanged: (value) {
                    setState(() => _outOfStockOnly = value ?? false);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          
          const Divider(height: 32),
          
          _buildExpandableSection(
            title: 'Price',
            isExpanded: _priceExpanded,
            onToggle: () {
              setState(() => _priceExpanded = !_priceExpanded);
            },
            child: Column(
              children: [
                RangeSlider(
                  values: _priceRange,
                  min: _minPrice,
                  max: _maxPrice,
                  divisions: 100,
                  activeColor: const Color.fromARGB(255, 209, 152, 66),
                  onChanged: (RangeValues values) {
                    setState(() => _priceRange = values);
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 209, 152, 66),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '৳ ${_priceRange.start.round()}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text('To'),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 209, 152, 66),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '৳ ${_priceRange.end.round()}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _applyFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 211, 153, 66),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Apply Filters',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          
          const SizedBox(height: 12),
          
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _clearFilters,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color.fromARGB(255, 204, 141, 48)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Clear Filters',
                style: TextStyle(color: Color.fromARGB(255, 163, 116, 44), fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection({
    required String title,
    required bool isExpanded,
    required VoidCallback onToggle,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onToggle,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              ),
            ],
          ),
        ),
        if (isExpanded) ...[
          const SizedBox(height: 16),
          child,
        ],
      ],
    );
  }
}