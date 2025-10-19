// lib/features/auth/providers/auth_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/user_model.dart';
import '../data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

// Auth Repository Provider
@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepository();
}

// Auth State Provider - FIXED
@riverpod
class Auth extends _$Auth {
  @override
  UserModel? build() {
    final repo = ref.read(authRepositoryProvider);
    return repo.getCurrentUserModel();
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required int age,
    required String address,
  }) async {
    try {
      final repo = ref.read(authRepositoryProvider);
      final user = await repo.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
        age: age,
        address: address,
      );
      
      // FIX: Handle null response
      if (user == null) {
        throw Exception('Registration failed: User is null');
      }
      state = user;
    } catch (e) {
      // Re-throw to handle in UI
      rethrow;
    }
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final repo = ref.read(authRepositoryProvider);
      final user = await repo.signInWithEmail(
        email: email,
        password: password,
      );
      
      // FIX: Handle null response
      if (user == null) {
        throw Exception('Login failed: Invalid email or password');
      }
      state = user;
    } catch (e) {
      // Re-throw to handle in UI
      rethrow;
    }
  }

  Future<void> signInWithPhone({
    required String phone,
    required String password,
  }) async {
    try {
      final repo = ref.read(authRepositoryProvider);
      final user = await repo.signInWithPhone(
        phone: phone,
        password: password,
      );
      
      // FIX: Handle null response
      if (user == null) {
        throw Exception('Phone login failed: User is null');
      }
      state = user;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> resetPasswordRequest(String email) async {
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.resetPasswordRequest(email);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updatePassword(String newPassword) async {
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.updatePassword(newPassword);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      final repo = ref.read(authRepositoryProvider);
      await repo.signOut();
      state = null;
    } catch (e) {
      rethrow;
    }
  }
}