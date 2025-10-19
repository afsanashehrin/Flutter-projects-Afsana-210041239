import 'package:flutter/material.dart';
import '../widgets/category_page_template.dart';

class OfferZoneScreen extends StatelessWidget {
  const OfferZoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CategoryPageTemplate(
      title: 'OFFER ZONE',
      category: 'offer-zone',
      filterCategories: [
        'OFFER ZONE',
        'Best Seller',
        'Mustard Oil',
        'Ghee (ঘি)',
        'Dates (খেজুর)',
        'খেজুর ভ্রষ্ট',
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