import 'package:equatable/equatable.dart';

/// Events for the AuthBloc.
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Event to check if the user is already logged in (on app start).
class CheckAuthStatusEvent extends AuthEvent {}

/// Event triggered when the user submits the login form.
class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

/// Event triggered when the user logs out.
class LogoutEvent extends AuthEvent {}
