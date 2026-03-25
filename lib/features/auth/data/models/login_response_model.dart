import '../../domain/entities/user.dart';

/// Model for login API response.
/// Extends the [User] domain entity with JSON serialization.
class LoginResponseModel extends User {
  const LoginResponseModel({
    required super.id,
    required super.email,
    required super.token,
  });

  /// Creates a [LoginResponseModel] from a JSON map.
  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      id: json['id'] as int? ?? 0,
      email: json['email'] as String? ?? '',
      token: json['token'] as String? ?? 'mock_token_${json['id']}',
    );
  }

  /// Converts this model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'token': token,
    };
  }
}
