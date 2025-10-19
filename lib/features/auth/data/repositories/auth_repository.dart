// lib/features/auth/data/repositories/auth_repository.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

class AuthRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Register with email and password
  Future<UserModel?> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required int age,
    required String address,
  }) async {
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name,
          'phone': phone,
          'age': age,
          'address': address,
        },
      );

      if (response.user != null) {
        return UserModel(
          id: response.user!.id,
          email: email,
          name: name,
          phone: phone,
          age: age,
          address: address,
        );
      }
      return null;
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  // Sign in with email and password
  Future<UserModel?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        final metadata = response.user!.userMetadata ?? {};
        return UserModel(
          id: response.user!.id,
          email: response.user!.email!,
          name: metadata['name'] ?? '',
          phone: metadata['phone'] ?? '',
          age: metadata['age'] ?? 0,
          address: metadata['address'] ?? '',
        );
      }
      return null;
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  // Sign in with phone (you'll need to set this up in Supabase)
  Future<UserModel?> signInWithPhone({
    required String phone,
    required String password,
  }) async {
    try {
      // This requires phone authentication to be enabled in Supabase
      // For now, we'll search by phone in metadata
      // You might want to create a custom function in Supabase for this
      throw UnimplementedError('Phone login requires custom implementation');
    } catch (e) {
      throw Exception('Phone login failed: ${e.toString()}');
    }
  }

  // Forgot password
  Future<void> resetPasswordRequest(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw Exception('Password reset request failed: ${e.toString()}');
    }
  }

  // Update password
  Future<void> updatePassword(String newPassword) async {
    try {
      await _supabase.auth.updateUser(
        UserAttributes(password: newPassword),
      );
    } catch (e) {
      throw Exception('Password update failed: ${e.toString()}');
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw Exception('Sign out failed: ${e.toString()}');
    }
  }

  // Get current user
  User? getCurrentUser() {
    return _supabase.auth.currentUser;
  }

  // Get current user model
  UserModel? getCurrentUserModel() {
    final user = _supabase.auth.currentUser;
    if (user != null) {
      final metadata = user.userMetadata ?? {};
      return UserModel(
        id: user.id,
        email: user.email!,
        name: metadata['name'] ?? '',
        phone: metadata['phone'] ?? '',
        age: metadata['age'] ?? 0,
        address: metadata['address'] ?? '',
      );
    }
    return null;
  }
}