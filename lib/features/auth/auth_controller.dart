import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/firebase_auth_service.dart';
import '../../models/app_user.dart';

final authControllerProvider = StateNotifierProvider<AuthController, bool>((ref) {
  return AuthController(ref.watch(authServiceProvider));
});

class AuthController extends StateNotifier<bool> {
  final FirebaseAuthService _authService;
  AuthController(this._authService) : super(false);

  Future<void> login(String email, String password, context) async {
    state = true; // Start loading
    try {
      final user = await _authService.signIn(email, password);
      if (user != null) {
        // Logic to fetch user role from Firestore would go here
        // For demo, we'll route based on email
        if (email.contains('admin')) {
          Navigator.pushReplacementNamed(context, '/admin_dashboard');
        } else if (email.contains('landlord')) {
          Navigator.pushReplacementNamed(context, '/landlord_dashboard');
        } else {
          Navigator.pushReplacementNamed(context, '/tenant_home');
        }
      }
    } catch (e) {
      // Handle error
    } finally {
      state = false; // Stop loading
    }
  }
}
