import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../models/login_request_model.dart';

/// Implementation of [AuthRepository].
/// Bridges the domain layer with the data layer, handling
/// API calls and local storage for session management.
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final SharedPreferences sharedPreferences;

  // SharedPreferences keys
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userEmailKey = 'user_email';
  static const String _userTokenKey = 'user_token';

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.sharedPreferences,
  });

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final request = LoginRequestModel(email: email, password: password);
      final user = await remoteDataSource.login(request);

      // Save login state locally
      await sharedPreferences.setBool(_isLoggedInKey, true);
      await sharedPreferences.setString(_userEmailKey, user.email);
      await sharedPreferences.setString(_userTokenKey, user.token);

      return user;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw const ServerFailure('An unexpected error occurred during login');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return sharedPreferences.getBool(_isLoggedInKey) ?? false;
  }

  @override
  Future<void> logout() async {
    await sharedPreferences.remove(_isLoggedInKey);
    await sharedPreferences.remove(_userEmailKey);
    await sharedPreferences.remove(_userTokenKey);
  }
}
