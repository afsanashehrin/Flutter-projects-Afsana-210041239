import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class HoneycombScreen extends StatelessWidget {
  const HoneycombScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Honeycomb',
      category: 'honeycomb',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Honey',
        'Honeycomb',
      ],
    );
  }
}
