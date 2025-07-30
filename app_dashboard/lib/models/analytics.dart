class Analytics {
  final int totalUsers;
  final int totalOrders;
  final double totalRevenue;
  final int totalRestaurants;
  final int totalDeliveries;
  final int totalFoods;

  Analytics({
    required this.totalUsers,
    required this.totalOrders,
    required this.totalRevenue,
    required this.totalRestaurants,
    required this.totalDeliveries,
    required this.totalFoods,
  });

  factory Analytics.fromJson(Map<String, dynamic> json) {
    return Analytics(
      totalUsers: json['totalStats']?['users'] ?? 0,
      totalOrders: json['totalStats']?['orders'] ?? 0,
      totalRevenue: (json['totalStats']?['revenue'] ?? 0).toDouble(),
      totalRestaurants: json['totalStats']?['restaurants'] ?? 0,
      totalDeliveries: json['totalStats']?['deliveries'] ?? 0,
      totalFoods: json['totalStats']?['foods'] ?? 0,
    );
  }
}
