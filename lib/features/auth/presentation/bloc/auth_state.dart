import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

/// States for the AuthBloc.
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any auth action.
class AuthInitial extends AuthState {}

/// Loading state while authentication is in progress.
class AuthLoading extends AuthState {}

/// State when the user is authenticated.
class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// State when the user is not authenticated.
class AuthUnauthenticated extends AuthState {}

/// State when an authentication error occurs.
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
