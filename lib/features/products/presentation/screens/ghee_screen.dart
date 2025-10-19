import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class GheeScreen extends StatelessWidget {
  const GheeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Ghee (ঘি)',
      category: 'ghee',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Ghee (ঘি)',
        'Organic Zone',
      ],
    );
  }
}