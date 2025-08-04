import 'package:app_dashboard/models/user.dart';

class Delivery {
  final String id;
  final String? order;
  final User driver;
  final User client;
  final String status;
  // TODO: Add other fields from the spec as needed

  Delivery({
    required this.id,
    this.order,
    required this.driver,
    required this.client,
    required this.status,
  });

  factory Delivery.fromJson(Map<String, dynamic> json) {
    return Delivery(
      id: json['_id'] ?? '',
      order: json['order'],
      driver: User.fromJson(json['driver'] ?? {}),
      client: User.fromJson(json['client'] ?? {}),
      status: json['status'] ?? '',
    );
  }
}
