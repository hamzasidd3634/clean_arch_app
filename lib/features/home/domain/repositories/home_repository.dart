import '../entities/post.dart';

/// Contract for the home repository.
/// The domain layer defines this interface; the data layer implements it.
abstract class HomeRepository {
  /// Fetches a list of posts from the API.
  Future<List<Post>> getPosts();
}
