// Why: Stores authenticated customer or admin identity and role information.
class UserModel {
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String role;

  const UserModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  // Why: JSON helpers prepare the model for REST API auth responses.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String? ?? '',
      role: json['role'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
      };
}
