class User {
  final String id;
  final String name;
  final String email;
  final String passwordHash;
  final String role;
  final String createdAt;
  String? lastLogin;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.passwordHash,
    this.role = 'employee',
    String? createdAt,
    this.lastLogin,
  }) : createdAt = createdAt ?? DateTime.now().toIso8601String();

  bool get isAdmin => role == 'admin';
  bool get isManager => role == 'manager' || role == 'admin';
  bool get canCreateProducts => role != 'employee';

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? passwordHash,
    String? role,
    String? lastLogin,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      role: role ?? this.role,
      createdAt: createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }
}