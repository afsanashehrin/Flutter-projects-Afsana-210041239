import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class TeaCoffeeScreen extends StatelessWidget {
  const TeaCoffeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Tea/Coffee',
      category: 'tea-coffee',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Tea/Coffee',
        'Tea/Snacks (চা-নাস্তা)',
      ],
    );
  }
}
