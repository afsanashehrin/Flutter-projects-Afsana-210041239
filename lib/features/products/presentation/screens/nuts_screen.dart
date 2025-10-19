import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class NutsSeedsScreen extends StatelessWidget {
  const NutsSeedsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Nuts & Seeds',
      category: 'nuts-seeds',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Nuts & Seeds',
        'Organic Zone',
      ],
    );
  }
}
