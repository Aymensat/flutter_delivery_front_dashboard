
class User {
  final String id;
  final String username;
  final String firstName;
  final String name;
  final String email;
  final String? image;
  final bool verified;
  final String phone;
  final String role;
  final String? vehicleType;
  final List<String> vehicleDocuments;
  final String status;
  final bool isOnline;
  final DateTime? lastActive;

  User({
    required this.id,
    required this.username,
    required this.firstName,
    required this.name,
    required this.email,
    this.image,
    required this.verified,
    required this.phone,
    required this.role,
    this.vehicleType,
    required this.vehicleDocuments,
    required this.status,
    required this.isOnline,
    this.lastActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      username: json['username'],
      firstName: json['firstName'],
      name: json['name'],
      email: json['email'],
      image: json['image'],
      verified: json['verified'],
      phone: json['phone'],
      role: json['role'],
      vehicleType: json['vehiculetype'],
      vehicleDocuments: List<String>.from(json['vehicleDocuments']),
      status: json['status'],
      isOnline: json['isOnline'],
      lastActive: json['lastActive'] != null
          ? DateTime.parse(json['lastActive'])
          : null,
    );
  }
}
