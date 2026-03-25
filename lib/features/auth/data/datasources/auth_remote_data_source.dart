import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

/// Contract for the auth remote data source.
abstract class AuthRemoteDataSource {
  Future<LoginResponseModel> login(LoginRequestModel request);
}

/// Implementation of [AuthRemoteDataSource] using Dio.
/// Communicates with the remote API for authentication.
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      // Using JSONPlaceholder POST /posts as a mock login endpoint
      final response = await dio.post(
        ApiConstants.loginEndpoint,
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Mock: create a response using the request email and response id
        final data = response.data as Map<String, dynamic>;
        return LoginResponseModel(
          id: data['id'] as int? ?? 1,
          email: request.email,
          token: 'mock_jwt_token_${data['id']}',
        );
      } else {
        throw ServerException(
          message: 'Login failed',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Network error during login',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
