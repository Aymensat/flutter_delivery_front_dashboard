import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/auth/auth_service.dart';
import 'package:app_dashboard/models/dashboard_stats.dart';
import 'package:app_dashboard/models/user.dart';
import 'package:app_dashboard/screens/login_screen.dart';
import 'package:app_dashboard/widgets/app_drawer.dart';
import 'package:app_dashboard/widgets/summary_card.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();
  User? _user;
  DashboardStats? _stats;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // Fetch user and stats in parallel to improve load time
    final userFuture = _apiService.getMe();
    final statsFuture = _apiService.getDashboardStats(); // No longer depends on userId

    // Await both futures
    final user = await userFuture;
    final stats = await statsFuture;

    if (mounted) { // Check if the widget is still in the tree
      setState(() {
        _user = user;
        _stats = stats;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_user != null ? 'Welcome, ${_user!.name}!' : 'Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final navigator = Navigator.of(context);
              await _authService.logout();
              navigator.pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: _user == null || _stats == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      children: [
                        SummaryCard(
                          title: 'Total Users',
                          value: _stats!.totalUsers.toString(),
                          icon: Icons.people,
                        ),
                        SummaryCard(
                          title: 'Total Orders',
                          value: _stats!.totalOrders.toString(),
                          icon: Icons.shopping_cart,
                        ),
                        SummaryCard(
                          title: 'Total Revenue',
                          value: '\$${_stats!.totalRevenue.toStringAsFixed(2)}',
                          icon: Icons.attach_money,
                        ),
                        SummaryCard(
                          title: 'New Orders',
                          value: _stats!.newOrders.toString(),
                          icon: Icons.new_releases,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
