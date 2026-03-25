import 'package:flutter/material.dart';
import '../../features/auth/presentation/pages/splash_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';

/// Centralized route management for the application.
/// Uses named routes for easy navigation and deep linking.
class AppRouter {
  // Private constructor
  AppRouter._();

  // ─── Route Names ───
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';

  /// Generates routes based on [RouteSettings].
  /// Returns a [MaterialPageRoute] for known routes,
  /// or a 404 page for unknown routes.
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text(
                '404 - Page Not Found\n${settings.name}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
    }
  }
}
