import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/models/delivery.dart';
import 'package:flutter/material.dart';

class DeliveriesScreen extends StatefulWidget {
  const DeliveriesScreen({super.key});

  @override
  State<DeliveriesScreen> createState() => _DeliveriesScreenState();
}

class _DeliveriesScreenState extends State<DeliveriesScreen> {
  final ApiService _apiService = ApiService();
  List<Delivery> _deliveries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDeliveries();
  }

  Future<void> _loadDeliveries() async {
    final deliveries = await _apiService.getDeliveries();
    setState(() {
      _deliveries = deliveries ?? [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deliveries'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _deliveries.length,
              itemBuilder: (context, index) {
                final delivery = _deliveries[index];
                return ListTile(
                  title: Text('Order #${delivery.order}'),
                  subtitle: Text('Driver: ${delivery.driver.name}\nClient: ${delivery.client.name}'),
                  trailing: Text(delivery.status),
                );
              },
            ),
    );
  }
}
