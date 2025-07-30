
class User {
  final String? id;
  final String? username;
  final String? firstName;
  final String? name;
  final String? email;
  final String? image;
  final bool? verified;
  final String? phone;
  final String? role;
  final String? vehicleType;
  final List<String>? vehicleDocuments;
  final String? status;
  final bool? isOnline;
  final DateTime? lastActive;

  User({
    this.id,
    this.username,
    this.firstName,
    this.name,
    this.email,
    this.image,
    this.verified,
    this.phone,
    this.role,
    this.vehicleType,
    this.vehicleDocuments,
    this.status,
    this.isOnline,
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
      vehicleDocuments: json['vehicleDocuments'] != null
          ? List<String>.from(json['vehicleDocuments'])
          : null,
      status: json['status'],
      isOnline: json['isOnline'],
      lastActive: json['lastActive'] != null
          ? DateTime.parse(json['lastActive'])
          : null,
    );
  }
}
