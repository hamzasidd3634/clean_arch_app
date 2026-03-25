import '../entities/user.dart';

/// Contract for the authentication repository.
/// The domain layer defines this interface; the data layer implements it.
abstract class AuthRepository {
  /// Attempts to log in with the given [email] and [password].
  /// Returns a [User] on success, throws on failure.
  Future<User> login({
    required String email,
    required String password,
  });

  /// Checks if the user is currently logged in (has a stored session).
  Future<bool> isLoggedIn();

  /// Logs the user out and clears stored session data.
  Future<void> logout();
}
