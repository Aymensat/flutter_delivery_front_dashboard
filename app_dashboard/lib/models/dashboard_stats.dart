
class DashboardStats {
  final int totalUsers;
  final int totalOrders;
  final double totalRevenue;
  final int newOrders;

  DashboardStats({
    required this.totalUsers,
    required this.totalOrders,
    required this.totalRevenue,
    required this.newOrders,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalUsers: json['totalStats']?['users'] ?? 0,
      totalOrders: json['totalStats']?['orders'] ?? 0,
      totalRevenue: (json['totalStats']?['revenue'] ?? 0).toDouble(),
      newOrders: json['todayStats']?['orders'] ?? 0,
    );
  }
}
