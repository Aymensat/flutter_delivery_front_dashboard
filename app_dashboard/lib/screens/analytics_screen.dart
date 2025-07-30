import 'package:flutter/material.dart';
import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/models/analytics.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final ApiService _apiService = ApiService();
  late Future<Analytics> _analyticsFuture;

  @override
  void initState() {
    super.initState();
    _analyticsFuture = _apiService.fetchAnalytics();
  }

  Future<void> _refreshAnalytics() async {
    setState(() {
      _analyticsFuture = _apiService.fetchAnalytics();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics')),
      body: RefreshIndicator(
        onRefresh: _refreshAnalytics,
        child: FutureBuilder<Analytics>(
          future: _analyticsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData) {
              return const Center(child: Text('No analytics data found.'));
            } else {
              final analytics = snapshot.data!;
              return GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.all(16.0),
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                children: [
                  _buildStatCard(
                    'Total Users',
                    analytics.totalUsers.toString(),
                  ),
                  _buildStatCard(
                    'Total Orders',
                    analytics.totalOrders.toString(),
                  ),
                  _buildStatCard(
                    'Total Revenue',
                    '\$${analytics.totalRevenue.toStringAsFixed(2)}',
                  ),
                  _buildStatCard(
                    'Total Restaurants',
                    analytics.totalRestaurants.toString(),
                  ),
                  _buildStatCard(
                    'Total Deliveries',
                    analytics.totalDeliveries.toString(),
                  ),
                  _buildStatCard(
                    'Total Foods',
                    analytics.totalFoods.toString(),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Card(
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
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
