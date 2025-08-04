import 'package:app_dashboard/models/restaurant.dart';

class Food {
  final String id;
  final String name;
  final String description;
  final String category;
  final double price;
  final Restaurant restaurant;
  final String? imageUrl;
  final bool isAvailable;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.restaurant,
    this.imageUrl,
    required this.isAvailable,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      restaurant: json['restaurant'] is String
          ? Restaurant(id: json['restaurant'], name: 'Unknown', description: '', address: '', contact: '', workingHours: '', cuisine: '', latitude: 0, longitude: 0, rating: 0)
          : Restaurant.fromJson(json['restaurant'] ?? {}),
      imageUrl: json['imageUrl'],
      isAvailable: json['isAvailable'] ?? false,
    );
  }
}
