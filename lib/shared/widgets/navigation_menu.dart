// lib/shared/widgets/navigation_menu.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[100],
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildMenuItem(context, 'OFFER ZONE', '/offer-zone'),
            _buildMenuItem(context, 'Best Seller', '/best-seller'),
            _buildMenuItem(context, 'Mustard Oil', '/mustard-oil'),
            _buildMenuItem(context, 'Ghee (ঘি)', '/ghee'),
            _buildMenuItem(context, 'Dates (খেজুর)', '/dates'),
            _buildMenuItem(context, 'খেজুর ভ্রষ্ট', '/dates'),
            _buildMenuItem(context, 'Honey', '/honey'),
            _buildMenuItem(context, 'Masala', '/masala'),
            _buildMenuItem(context, 'Nuts & Seeds', '/nuts-seeds'),
            _buildMenuItem(context, 'Tea/Coffee', '/tea-coffee'),
            _buildMenuItem(context, 'Honeycomb', '/honeycomb'),
            _buildMenuItem(context, 'Organic Zone', '/organic-zone'),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, String route) {
    final isActive = GoRouterState.of(context).uri.path == route;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: () => context.go(route),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? Colors.orange : Colors.black87,
          ),
        ),
      ),
    );
  }
}