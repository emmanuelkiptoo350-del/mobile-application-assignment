import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app_theme.dart';
import 'features/auth/splash_screen.dart';
import 'features/auth/welcome_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/register_screen.dart';
import 'features/tenant/home_screen.dart';
import 'features/tenant/bookings_screen.dart';
import 'features/tenant/maintenance_request_screen.dart';
import 'features/landlord/dashboard_screen.dart';
import 'features/landlord/add_property_screen.dart';
import 'features/admin/dashboard_screen.dart';

// import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase is currently inactive as requested
  /*
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }
  */
  
  runApp(
    const ProviderScope(
      child: HalisiApp(),
    ),
  );
}

class HalisiApp extends StatelessWidget {
  const HalisiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Halisi App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/tenant_home': (context) => const TenantHomeScreen(),
        '/tenant_bookings': (context) => const BookingsScreen(),
        '/tenant_maintenance': (context) => const MaintenanceRequestScreen(),
        '/landlord_dashboard': (context) => const LandlordDashboard(),
        '/landlord_add_property': (context) => const AddPropertyScreen(),
        '/admin_dashboard': (context) => const AdminDashboard(),
      },
    );
  }
}
