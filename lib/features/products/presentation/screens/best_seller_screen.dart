import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class BestSellerScreen extends StatelessWidget {
  const BestSellerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Best Seller',
      category: 'best-seller',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Mustard Oil',
        'Ghee (ঘি)',
        'Dates (খেজুর)',
        'Honey',
        'Masala',
        'Nuts & Seeds',
        'Tea/Coffee',
        'Honeycomb',
        'Organic Zone',
      ],
    );
  }
}
