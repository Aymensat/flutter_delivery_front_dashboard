import 'package:app_dashboard/models/order.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${order.reference}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailCard(
                context,
                title: 'Order Summary',
                details: {
                  'Reference:': '#${order.reference}',
                  'Status:': order.status,
                  'Payment Status:': order.paymentStatus,
                  'Total Price:': '\$${order.totalPrice.toStringAsFixed(2)}',
                  'Created At:': DateFormat.yMd().add_jm().format(order.createdAt),
                },
              ),
              const SizedBox(height: 16),
              _buildDetailCard(
                context,
                title: 'Delivery Details',
                details: {
                  'Phone:': order.phone,
                  'Address:': 'Lat: ${order.latitude}, Lng: ${order.longitude}',
                  'Service:': order.serviceMethod,
                  'Livreur ID:': order.livreurId ?? 'Not Assigned',
                },
              ),
              const SizedBox(height: 16),
              _buildItemsCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailCard(BuildContext context, {required String title, required Map<String, String> details}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...details.entries.map((entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(entry.value),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order Items', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...order.items.map((item) => ListTile(
                  title: Text('Food ID: ${item.foodId}'),
                  subtitle: Text('Excluded: ${item.excludedIngredients.join(', ')}'),
                  trailing: Text('Qty: ${item.quantity}'),
                )),
          ],
        ),
      ),
    );
  }
}
