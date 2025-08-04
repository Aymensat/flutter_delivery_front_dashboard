import 'package:app_dashboard/auth/auth_service.dart';
import 'package:app_dashboard/screens/analytics_screen.dart';
import 'package:app_dashboard/screens/dashboard_screen.dart';
import 'package:app_dashboard/screens/feedback_screen.dart';
import 'package:app_dashboard/screens/login_screen.dart';
import 'package:app_dashboard/screens/orders_screen.dart';
import 'package:app_dashboard/screens/route_optimization_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AuthService _authService = AuthService();
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final token = await _authService.getToken();
    setState(() {
      _isLoggedIn = token != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: _isLoggedIn ? const DashboardScreen() : const LoginScreen(),
      routes: {
        '/analytics': (context) => const AnalyticsScreen(),
        '/orders': (context) => const OrdersScreen(),
        '/feedback': (context) => const FeedbackScreen(),
        '/route-optimization': (context) => const RouteOptimizationScreen(),
      },
    );
  }
}
