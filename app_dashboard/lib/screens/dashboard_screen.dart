import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/auth/auth_service.dart';
import 'package:app_dashboard/models/analytics.dart';
import 'package:app_dashboard/models/user.dart';
import 'package:app_dashboard/screens/login_screen.dart';
import 'package:app_dashboard/widgets/app_drawer.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();
  Future<Analytics>? _analyticsFuture;
  User? _user;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _analyticsFuture = _apiService.fetchAnalytics();
    });
    final user = await _apiService.getMe();
    if (mounted) {
      setState(() {
        _user = user;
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
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: FutureBuilder<Analytics>(
          future: _analyticsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData) {
              return const Center(child: Text('No data available'));
            }

            final analytics = snapshot.data!;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      children: [
                        _buildStatCard(
                          'Total Users',
                          analytics.totalUsers.toString(),
                          Icons.people,
                        ),
                        _buildStatCard(
                          'Total Orders',
                          analytics.totalOrders.toString(),
                          Icons.shopping_cart,
                        ),
                        _buildStatCard(
                          'Total Revenue',
                          '\$${analytics.totalRevenue.toStringAsFixed(2)}',
                          Icons.attach_money,
                        ),
                        _buildStatCard(
                          'Total Restaurants',
                          analytics.totalRestaurants.toString(),
                          Icons.restaurant,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Last 30 Days Orders',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 300,
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: [
                                for (
                                  var i = 0;
                                  i < analytics.chartData.length;
                                  i++
                                )
                                  FlSpot(
                                    i.toDouble(),
                                    analytics.chartData[i].orders.toDouble(),
                                  ),
                              ],
                              gradient: const LinearGradient(
                                colors: [Colors.blue, Colors.green],
                              ),
                              barWidth: 4,
                              isStrokeCapRound: true,
                              dotData: const FlDotData(show: false),
                              belowBarData: BarAreaData(show: false),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Theme.of(context).primaryColor),
            const SizedBox(height: 8.0),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8.0),
            Text(
              value,
              style: Theme.of(context).textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
