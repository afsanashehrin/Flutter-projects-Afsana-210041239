import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class MasalaScreen extends StatelessWidget {
  const MasalaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Masala',
      category: 'masala',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Masala',
        'Organic Zone',
      ],
    );
  }
}
