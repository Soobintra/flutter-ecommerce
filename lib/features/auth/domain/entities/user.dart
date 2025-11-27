import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    required this.createdAt,
  });

  bool get isAdmin => role == 'ADMIN';

  @override
  List<Object?> get props => [id, name, email, phone, role, createdAt];
}
