// lib/shared/widgets/app_bar_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/data/models/user_model.dart'; // ADD THIS IMPORT

class CustomAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final bool showBackButton;

  const CustomAppBar({
    super.key,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(authProvider);
    final isLoggedIn = currentUser != null;
    
    return Container(
      color: Colors.white,
      child: Column(
        mainAxisSize: MainAxisSize.min, // Prevents overflow
        children: [
          // Top bar with contact info - FIXED HEIGHT
          Container(
            height: 28, // Reduced height
            color: Colors.orange,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.phone, size: 12, color: Colors.white),
                  const SizedBox(width: 4),
                  const Text(
                    'আমাদের যে কোন পণ্য অর্ডার করতে কল বা WhatsApp করুন: +8801321208940 | ',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.phone, size: 12, color: Colors.white),
                  const SizedBox(width: 4),
                  const Text(
                    'হট লাইন: 09642922922',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
          
          // Main app bar - FIXED HEIGHT
          Container(
            height: 56, // Fixed height
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (showBackButton) ...[
                  IconButton(
                    icon: const Icon(Icons.arrow_back, size: 20),
                    onPressed: () => context.pop(),
                  ),
                  const SizedBox(width: 4),
                ],
                
                // Search icon
                IconButton(
                  icon: const Icon(Icons.search, size: 20),
                  onPressed: () {
                    // TODO: Implement search
                  },
                ),
                
                const Spacer(),
                
                // Your Custom Image
                InkWell(
                  onTap: () => context.go('/'),
                  child: Container(
                    height: 56, // Reduced size
                    width: 106,
                    child: Image.asset(
                      'assets/images/login_header.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.image, size: 20),
                        );
                      },
                    ),
                  ),
                ),
                
                const Spacer(),
                
                // User section
                if (isLoggedIn) 
                  _buildUserMenu(currentUser, ref, context)
                else
                  IconButton(
                    icon: const Icon(Icons.person_outline, size: 20),
                    onPressed: () => context.push('/login'),
                    tooltip: 'Login',
                  ),
                
                // Cart icon
                IconButton(
  icon: const Icon(Icons.shopping_bag_outlined, size: 20),
  onPressed: () => context.push('/cart'), // Navigate to checkout page
  tooltip: 'Cart',
),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserMenu(UserModel currentUser, WidgetRef ref, BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 40),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.person, size: 18),
            const SizedBox(width: 4),
            Text(
              currentUser.name.isNotEmpty ? currentUser.name : 'User',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            const Icon(Icons.arrow_drop_down, size: 18),
          ],
        ),
      ),
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person_outline, size: 16),
              SizedBox(width: 8),
              Text('Profile', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'orders',
          child: Row(
            children: [
              Icon(Icons.shopping_bag_outlined, size: 16),
              SizedBox(width: 8),
              Text('My Orders', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'settings',
          child: Row(
            children: [
              Icon(Icons.settings_outlined, size: 16),
              SizedBox(width: 8),
              Text('Settings', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: Colors.red, size: 16),
              SizedBox(width: 8),
              Text('Logout', style: TextStyle(color: Colors.red, fontSize: 12)),
            ],
          ),
        ),
      ],
      onSelected: (value) async {
        switch (value) {
          case 'profile':
            break;
          case 'orders':
            break;
          case 'settings':
            context.push('/settings');
            break;
          case 'logout':
            await ref.read(authProvider.notifier).signOut();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out successfully')),
              );
              context.go('/');
            }
            break;
        }
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(84); // Total height (28 + 56)
}