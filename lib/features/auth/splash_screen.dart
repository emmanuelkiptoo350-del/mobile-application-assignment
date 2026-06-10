import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/app_colors.dart';
import '../../services/firebase_auth_service.dart';
import '../../models/app_user.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _checkInitialState();
  }

  void _checkInitialState() async {
    // Wait for the splash animation/duration
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted || _navigated) return;

    final authUser = ref.read(authStateProvider);
    _handleNavigation(authUser);
  }

  void _handleNavigation(AppUser? user) {
    if (_navigated || !mounted) return;
    _navigated = true;

    if (user != null) {
      switch (user.role) {
        case UserRole.tenant:
          Navigator.pushReplacementNamed(context, '/tenant_home');
          break;
        case UserRole.landlord:
          Navigator.pushReplacementNamed(context, '/landlord_dashboard');
          break;
        case UserRole.admin:
          Navigator.pushReplacementNamed(context, '/admin_dashboard');
          break;
      }
    } else {
      Navigator.pushReplacementNamed(context, '/welcome');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for auth state changes
    ref.listen(authStateProvider, (previous, next) {
      if (!_navigated) {
        _handleNavigation(next);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home_work, size: 100, color: Colors.white),
            const SizedBox(height: 24),
            const Text(
              'HALISI APP',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const Text(
              'FIND • RENT • LIVE BETTER',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
