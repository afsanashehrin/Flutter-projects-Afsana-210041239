// lib/features/auth/data/models/user_model.dart
class UserModel {
  final String id;
  final String email;
  final String name;
  final String phone;
  final int age;
  final String address;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.age,
    required this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      age: json['age'] as int? ?? 0,
      address: json['address'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'age': age,
      'address': address,
    };
  }

  Map<String, dynamic> toMetadata() {
    return {
      'name': name,
      'phone': phone,
      'age': age,
      'address': address,
    };
  }
}