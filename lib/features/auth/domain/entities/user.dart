import 'package:equatable/equatable.dart';

/// Domain entity representing an authenticated user.
/// This is a pure business object with no framework dependencies.
class User extends Equatable {
  final int id;
  final String email;
  final String token;

  const User({
    required this.id,
    required this.email,
    required this.token,
  });

  @override
  List<Object?> get props => [id, email, token];
}
