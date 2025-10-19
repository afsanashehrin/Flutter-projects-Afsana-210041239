import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class OrganicZoneScreen extends StatelessWidget {
  const OrganicZoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Organic Zone',
      category: 'organic-zone',
      filterCategories: [
        'Organic Zone',
        'Mustard Oil',
        'Ghee (ঘি)',
        'Honey',
        'Masala',
        'Nuts & Seeds',
      ],
    );
  }
}