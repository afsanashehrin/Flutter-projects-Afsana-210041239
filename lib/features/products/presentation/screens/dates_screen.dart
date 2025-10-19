import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class DatesScreen extends StatelessWidget {
  const DatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'Dates (খেজুর)',
      category: 'dates',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Dates (খেজুর)',
        'খেজুর ভ্রষ্ট',
      ],
    );
  }
}