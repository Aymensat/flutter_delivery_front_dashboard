
import 'package:flutter/foundation.dart';

// Helper function to safely extract an ID from a dynamic value
String _getId(dynamic data) {
  if (data is String) {
    return data;
  }
  if (data is Map<String, dynamic> && data.containsKey('_id')) {
    return data['_id'] as String? ?? '';
  }
  return '';
}

class Order {
  final String id;
  final String userId;
  final String restaurantId;
  final String restaurantName;
  final double restaurantLatitude;
  final double restaurantLongitude;
  final List<OrderItem> items;
  final double totalPrice;
  final double subtotal;
  final double deliveryFee;
  final String status;
  final String paymentStatus;
  final String serviceMethod;
  final String paymentMethod;
  final int reference;
  final String phone;
  final double latitude;
  final double longitude;
  final int cookingTime;
  final String? livreurId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.restaurantName,
    required this.restaurantLatitude,
    required this.restaurantLongitude,
    required this.items,
    required this.totalPrice,
    required this.subtotal,
    required this.deliveryFee,
    required this.status,
    required this.paymentStatus,
    required this.serviceMethod,
    required this.paymentMethod,
    required this.reference,
    required this.phone,
    required this.latitude,
    required this.longitude,
    required this.cookingTime,
    this.livreurId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    // Added for debugging network data issues
    debugPrint('[Order.fromJson] Parsing a new order: $json');

    try {
      return Order(
        id: json['_id'] ?? '',
        userId: _getId(json['user']), // Robustly handle user ID
        restaurantId: _getId(json['restaurant']), // Robustly handle restaurant ID
        restaurantName: json['restaurantName'] ?? 'N/A',
        restaurantLatitude: (json['restaurantLatitude'] as num?)?.toDouble() ?? 0.0,
        restaurantLongitude: (json['restaurantLongitude'] as num?)?.toDouble() ?? 0.0,
        items: (json['items'] as List<dynamic>?)
                ?.map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
                .toList() ??
            [],
        totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
        subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
        deliveryFee: (json['deliveryFee'] as num?)?.toDouble() ?? 0.0,
        status: json['status'] ?? 'pending',
        paymentStatus: json['paymentStatus'] ?? 'pending',
        serviceMethod: json['serviceMethod'] ?? 'delivery',
        paymentMethod: json['paymentMethod'] ?? 'credit-card',
        reference: json['reference'] as int? ?? 0,
        phone: json['phone'] ?? '',
        latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
        longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
        cookingTime: json['cookingTime'] as int? ?? 0,
        livreurId: json['livreur'] == null ? null : _getId(json['livreur']), // Handle potential object
        createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
        updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      );
    } catch (e, s) {
      debugPrint('Error parsing Order from JSON: $e');
      debugPrint('Stack trace: $s');
      rethrow;
    }
  }
}

class OrderItem {
  final String foodId;
  final int quantity;
  final List<String> excludedIngredients;

  OrderItem({
    required this.foodId,
    required this.quantity,
    required this.excludedIngredients,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    debugPrint('[OrderItem.fromJson] Parsing a new order item: $json');
    return OrderItem(
      foodId: _getId(json['food']), // Robustly handle food ID
      quantity: json['quantity'] as int? ?? 0,
      excludedIngredients: (json['excludedIngredients'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}
