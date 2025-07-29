
import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/models/restaurant.dart';
import 'package:flutter/material.dart';

class RestaurantsScreen extends StatefulWidget {
  const RestaurantsScreen({super.key});

  @override
  State<RestaurantsScreen> createState() => _RestaurantsScreenState();
}

class _RestaurantsScreenState extends State<RestaurantsScreen> {
  final ApiService _apiService = ApiService();
  List<Restaurant> _restaurants = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRestaurants();
  }

  Future<void> _loadRestaurants() async {
    final restaurants = await _apiService.getRestaurants();
    setState(() {
      _restaurants = restaurants ?? [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurants'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _restaurants.length,
              itemBuilder: (context, index) {
                final restaurant = _restaurants[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: restaurant.imageUrl != null
                        ? NetworkImage(restaurant.imageUrl!)
                        : null,
                    child: restaurant.imageUrl == null
                        ? const Icon(Icons.restaurant)
                        : null,
                  ),
                  title: Text(restaurant.name),
                  subtitle: Text(restaurant.address),
                  trailing: Text('${restaurant.rating} ★'),
                );
              },
            ),
    );
  }
}
