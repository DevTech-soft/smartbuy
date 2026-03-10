class User {
  final String? id;
  final String email;
  final String fullName;
  final String phone;
  final String password;
  final bool disabled;
  final List<String> roles;
  final String token;
  final String code;
  // ignore: non_constant_identifier_names
  final DateTime createdAt;
  // ignore: non_constant_identifier_names
  final DateTime updatedAt;

  User({
    this.id,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.password,
    required this.disabled,
    required this.roles,
    required this.token,
    required this.code,
    // ignore: non_constant_identifier_names
    required this.createdAt,
    // ignore: non_constant_identifier_names
    required this.updatedAt,
  });

  bool get isUser {
    return roles.contains('user');
  }
}
