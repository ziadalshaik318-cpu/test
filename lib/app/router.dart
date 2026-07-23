import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/add_person/add_person_screen.dart';
import '../screens/auth/forgot_password.dart';
import '../screens/auth/login.dart';
import '../screens/auth/register.dart';
import '../screens/details/person_details.dart';
import '../screens/home/dashboard.dart';
import '../screens/reports/reports_screen.dart';
import '../screens/search/search_screen.dart';
import '../screens/splash/splash_screen.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const Dashboard(),
      ),
      GoRoute(
        path: '/add-person',
        builder: (context, state) => const AddPersonScreen(),
      ),
      GoRoute(
        path: '/details',
        builder: (context, state) => PersonDetails(
          person: state.extra as dynamic,
        ),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/reports',
        builder: (context, state) => const ReportsScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Settings'),
      ),
    ],
  );
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title screen is ready for expansion.')),
    );
  }
}
