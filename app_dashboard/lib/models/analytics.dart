class Analytics {
  final int totalUsers;
  final int totalOrders;
  final double totalRevenue;
  final int totalRestaurants;
  final int totalDeliveries;
  final int totalFoods;
  final List<ChartData> chartData;

  Analytics({
    required this.totalUsers,
    required this.totalOrders,
    required this.totalRevenue,
    required this.totalRestaurants,
    required this.totalDeliveries,
    required this.totalFoods,
    required this.chartData,
  });

  factory Analytics.fromJson(Map<String, dynamic> json) {
    return Analytics(
      totalUsers: json['totalStats']?['users'] ?? 0,
      totalOrders: json['totalStats']?['orders'] ?? 0,
      totalRevenue: (json['totalStats']?['revenue'] ?? 0).toDouble(),
      totalRestaurants: json['totalStats']?['restaurants'] ?? 0,
      totalDeliveries: json['totalStats']?['deliveries'] ?? 0,
      totalFoods: json['totalStats']?['foods'] ?? 0,
      chartData: (json['chartData'] as List?)
              ?.map((item) => ChartData.fromJson(item))
              .toList() ??
          [],
    );
  }
}

class ChartData {
  final String date;
  final int orders;
  final double revenue;

  ChartData({
    required this.date,
    required this.orders,
    required this.revenue,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    return ChartData(
      date: json['date'] ?? '',
      orders: json['orders'] ?? 0,
      revenue: (json['revenue'] ?? 0).toDouble(),
    );
  }
}
