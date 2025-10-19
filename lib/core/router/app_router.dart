// lib/core/router/app_router.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/products/presentation/screens/offer_zone_screen.dart';
import '../../features/products/presentation/screens/best_seller_screen.dart';
import '../../features/products/presentation/screens/mustard_oil_screen.dart';
import '../../features/products/presentation/screens/ghee_screen.dart';
import '../../features/products/presentation/screens/dates_screen.dart';
import '../../features/products/presentation/screens/honey_screen.dart';
import '../../features/products/presentation/screens/masala_screen.dart';
import '../../features/products/presentation/screens/nuts_seeds_screen.dart';
import '../../features/products/presentation/screens/tea_coffee_screen.dart';
import '../../features/products/presentation/screens/honeycomb_screen.dart';
import '../../features/products/presentation/screens/organic_zone_screen.dart';
import '../../features/cart/presentation/screens/cart_screen.dart'; 
import '../../features/checkout/presentation/screens/checkout_screen.dart';
import '../../features/checkout/data/models/order_model.dart';
import '../../features/checkout/presentation/screens/order_success_screen.dart';
import '../../features/home/presentation/screens/collection_products_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        name: 'reset-password',
        builder: (context, state) {
          final token = state.uri.queryParameters['token'] ?? '';
          return ResetPasswordScreen(token: token);
        },
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/offer-zone',
        name: 'offer-zone',
        builder: (context, state) => const OfferZoneScreen(),
      ),
      GoRoute(
        path: '/best-seller',
        name: 'best-seller',
        builder: (context, state) => const BestSellerScreen(),
      ),
      GoRoute(
        path: '/mustard-oil',
        name: 'mustard-oil',
        builder: (context, state) => const MustardOilScreen(),
      ),
      GoRoute(
        path: '/ghee',
        name: 'ghee',
        builder: (context, state) => const GheeScreen(),
      ),
      GoRoute(
        path: '/dates',
        name: 'dates',
        builder: (context, state) => const DatesScreen(),
      ),
      GoRoute(
        path: '/honey',
        name: 'honey',
        builder: (context, state) => const HoneyScreen(),
      ),
      GoRoute(
        path: '/masala',
        name: 'masala',
        builder: (context, state) => const MasalaScreen(),
      ),
      GoRoute(
        path: '/nuts-seeds',
        name: 'nuts-seeds',
        builder: (context, state) => const NutsSeedsScreen(),
      ),
      GoRoute(
        path: '/tea-coffee',
        name: 'tea-coffee',
        builder: (context, state) => const TeaCoffeeScreen(),
      ),
      GoRoute(
        path: '/honeycomb',
        name: 'honeycomb',
        builder: (context, state) => const HoneycombScreen(),
      ),
      GoRoute(
        path: '/organic-zone',
        name: 'organic-zone',
        builder: (context, state) => const OrganicZoneScreen(),
      ),
      GoRoute(
        path: '/cart',
        name: 'cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/checkout',
        name: 'checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/order-success',
        name: 'order-success',
        builder: (context, state) {
          final order = state.extra as OrderModel?;
          return OrderSuccessScreen(order: order);
        },
      ),
      // In your app_router.dart, add this route
GoRoute(
  path: '/collection/:collectionId',
  builder: (context, state) {
    final collectionId = state.pathParameters['collectionId']!;
    final collectionName = state.uri.queryParameters['name'] ?? 'Collection';
    return CollectionProductsScreen(
      collectionId: collectionId,
      collectionName: collectionName,
    );
  },
),
    ],
  );
});