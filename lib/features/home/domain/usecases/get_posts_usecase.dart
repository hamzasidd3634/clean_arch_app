import '../../../../core/usecases/usecase.dart';
import '../entities/post.dart';
import '../repositories/home_repository.dart';

/// Use case for fetching all posts.
/// Encapsulates the business logic of retrieving posts data.
class GetPostsUseCase extends UseCase<List<Post>, NoParams> {
  final HomeRepository repository;

  GetPostsUseCase(this.repository);

  @override
  Future<List<Post>> call(NoParams params) {
    return repository.getPosts();
  }
}
