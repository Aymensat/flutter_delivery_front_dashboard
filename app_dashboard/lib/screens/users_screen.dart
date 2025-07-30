
import 'package:app_dashboard/api/api_service.dart';
import 'package:app_dashboard/models/user.dart';

import 'package:flutter/material.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final ApiService _apiService = ApiService();
  List<User> _users = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    final users = await _apiService.getUsers();
    debugPrint('Users loaded: ${users?.length}');
    setState(() {
      _users = users ?? [];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _users.length,
              itemBuilder: (context, index) {
                final user = _users[index];
                debugPrint('Building user: ${user.name}');
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: user.image != null && user.image!.isNotEmpty
                        ? NetworkImage('http://10.0.2.2:3000${user.image!}')
                        : null,
                    child: user.image == null || user.image!.isEmpty
                        ? const Icon(Icons.person)
                        : null,
                  ),
                  title: Text(user.name ?? 'No Name'),
                  subtitle: Text(user.email ?? 'No Email'),
                  trailing: Text(user.role ?? 'No Role'),
                );
              },
            ),
    );
  }
}
