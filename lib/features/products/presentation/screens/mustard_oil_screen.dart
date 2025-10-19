import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class MustardOilScreen extends StatelessWidget {
  const MustardOilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Mustard Oil',
      category: 'mustard-oil',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Mustard Oil',
        'Organic Zone',
      ],
    );
  }
}
