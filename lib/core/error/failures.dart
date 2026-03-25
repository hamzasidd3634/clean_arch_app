import 'package:equatable/equatable.dart';

/// Base failure class for handling errors across the app.
/// All specific failures extend this class.
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Failure representing server-side errors (e.g., 500, timeout).
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Server error occurred']);
}

/// Failure representing network connectivity issues.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection']);
}

/// Failure representing local cache/storage errors.
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Cache error occurred']);
}

/// Failure for authentication-related errors.
class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Authentication failed']);
}
