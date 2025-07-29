
import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/models/food.dart';
import 'package:flutter/material.dart';

class FoodsScreen extends StatefulWidget {
  const FoodsScreen({super.key});

  @override
  State<FoodsScreen> createState() => _FoodsScreenState();
}

class _FoodsScreenState extends State<FoodsScreen> {
  final ApiService _apiService = ApiService();
  List<Food> _foods = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFoods();
  }

  Future<void> _loadFoods() async {
    final foods = await _apiService.getFoods();
    setState(() {
      _foods = foods ?? [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foods'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _foods.length,
              itemBuilder: (context, index) {
                final food = _foods[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: food.imageUrl != null
                        ? NetworkImage(food.imageUrl!)
                        : null,
                    child: food.imageUrl == null
                        ? const Icon(Icons.fastfood)
                        : null,
                  ),
                  title: Text(food.name),
                  subtitle: Text(food.category),
                  trailing: Text('\$${food.price.toStringAsFixed(2)}'),
                );
              },
            ),
    );
  }
}
