import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/post_model.dart';

/// Contract for the home remote data source.
abstract class HomeRemoteDataSource {
  Future<List<PostModel>> getPosts();
}

/// Implementation of [HomeRemoteDataSource] using Dio.
/// Fetches posts from the JSONPlaceholder API.
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio dio;

  HomeRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<PostModel>> getPosts() async {
    try {
      final response = await dio.get(ApiConstants.postsEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        return data
            .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          message: 'Failed to fetch posts',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      throw ServerException(
        message: e.message ?? 'Network error while fetching posts',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
