import 'dart:convert';
import 'package:app_dashboard/auth/auth_service.dart';
import 'package:app_dashboard/models/analytics.dart';
import 'package:app_dashboard/models/dashboard_stats.dart';
import 'package:app_dashboard/models/delivery.dart';
import 'package:app_dashboard/models/food.dart';
import 'package:app_dashboard/models/order.dart';
import 'package:app_dashboard/models/restaurant.dart';
import 'package:app_dashboard/models/user.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String _baseUrl = 'http://10.0.2.2:3000/api';
  final AuthService _authService = AuthService();

  Future<Analytics> fetchAnalytics() async {
    final token = await _authService.getToken();
    if (token == null) {
      throw Exception('No token found');
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/analytics'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return Analytics.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load analytics');
    }
  }

  Future<User?> getMe() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/users/me'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return User.fromJson(jsonDecode(response.body));
    } else {
      return null;
    }
  }

  Future<DashboardStats?> getDashboardStats() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/analytics'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      return DashboardStats.fromJson(jsonDecode(response.body));
    } else {
      return null;
    }
  }

  Future<List<User>?> getUsers() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/users'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      debugPrint('Users response: ${response.body}');
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => User.fromJson(json)).toList();
    } else {
      return null;
    }
  }

  Future<List<Delivery>?> getDeliveries() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/deliveries'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Delivery.fromJson(json)).toList();
    } else {
      return null;
    }
  }

  Future<List<Restaurant>?> getRestaurants() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/restaurants'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Restaurant.fromJson(json)).toList();
    } else {
      return null;
    }
  }

  Future<List<Food>?> getFoods() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/foods'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      debugPrint('Foods response: ${response.body}');
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Food.fromJson(json)).toList();
    } else {
      return null;
    }
  }

  Future<List<Order>?> getOrders() async {
    final token = await _authService.getToken();
    if (token == null) {
      return null;
    }

    final response = await http.get(
      Uri.parse('$_baseUrl/orders'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      debugPrint('Orders response: ${response.body}');
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Order.fromJson(json)).toList();
    } else {
      return null;
    }
  }
}

