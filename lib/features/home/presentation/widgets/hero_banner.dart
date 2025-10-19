// lib/features/home/presentation/widgets/hero_banner.dart
import 'package:flutter/material.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 500,
      child: Image.asset(
        'assets/images/banner.png', // CORRECT PATH
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Colors.orange,
            child: const Center(
              child: Icon(Icons.image, size: 50, color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}