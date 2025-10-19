import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class HoneyScreen extends StatelessWidget {
  const HoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Honey',
      category: 'honey',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Honey',
        'Honeycomb',
        'Organic Zone',
      ],
    );
  }
}