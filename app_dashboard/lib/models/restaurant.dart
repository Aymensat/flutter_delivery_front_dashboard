class Restaurant {
  final String id;
  final String name;
  final String description;
  final String address;
  final String contact;
  final String workingHours;
  final String cuisine;
  final double latitude;
  final double longitude;
  final double rating;
  final String? imageUrl;

  Restaurant({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.contact,
    required this.workingHours,
    required this.cuisine,
    required this.latitude,
    required this.longitude,
    required this.rating,
    this.imageUrl,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      address: json['address'] ?? '',
      contact: json['contact'] ?? '',
      workingHours: json['workingHours'] ?? '',
      cuisine: json['cuisine'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'],
    );
  }
}
