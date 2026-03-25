import 'package:equatable/equatable.dart';
import '../../domain/entities/post.dart';

/// States for the HomeBloc.
abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

/// Initial state before posts are loaded.
class HomeInitial extends HomeState {}

/// Loading state while posts are being fetched.
class HomeLoading extends HomeState {}

/// State when posts are successfully loaded.
class HomeLoaded extends HomeState {
  final List<Post> posts;

  const HomeLoaded(this.posts);

  @override
  List<Object?> get props => [posts];
}

/// State when an error occurs while fetching posts.
class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
