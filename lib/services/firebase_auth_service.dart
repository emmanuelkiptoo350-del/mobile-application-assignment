import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/app_user.dart';

// This provider manages the authentication service
final authServiceProvider = Provider((ref) => FirebaseAuthService());

// This provider tracks the current logged-in user
final authStateProvider = StateProvider<AppUser?>((ref) => null);

class FirebaseAuthService {
  // In-memory user database for development without Firebase
  static final Map<String, AppUser> _mockUserDb = {
    'admin@halisi.com': AppUser(
      uid: 'admin123',
      fullName: 'System Admin',
      email: 'admin@halisi.com',
      phoneNumber: '0700000000',
      role: UserRole.admin,
      createdAt: DateTime.now(),
    ),
    'landlord@halisi.com': AppUser(
      uid: 'landlord123',
      fullName: 'John Landlord',
      email: 'landlord@halisi.com',
      phoneNumber: '0711111111',
      role: UserRole.landlord,
      createdAt: DateTime.now(),
    ),
    'tenant@halisi.com': AppUser(
      uid: 'tenant123',
      fullName: 'Alice Tenant',
      email: 'tenant@halisi.com',
      phoneNumber: '0722222222',
      role: UserRole.tenant,
      createdAt: DateTime.now(),
    ),
  };

  // Mocked Auth State Stream
  Stream<AppUser?> get authStateChanges => Stream.value(null);

  AppUser? _currentUser;
  AppUser? get currentUser => _currentUser;

  Future<AppUser?> signIn(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final user = _mockUserDb[email.trim().toLowerCase()];
    if (user != null && password.length >= 6) {
      _currentUser = user;
      return user;
    }
    return null;
  }

  Future<AppUser?> signUp({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
    required UserRole role,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final newEmail = email.trim().toLowerCase();
    if (_mockUserDb.containsKey(newEmail)) {
      throw 'User already exists with this email';
    }

    final newUser = AppUser(
      uid: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: fullName,
      email: newEmail,
      phoneNumber: phoneNumber,
      role: role,
      createdAt: DateTime.now(),
    );

    // Save to mock DB
    _mockUserDb[newEmail] = newUser;
    _currentUser = newUser;
    return newUser;
  }

  Future<void> signOut() async {
    _currentUser = null;
  }
}
