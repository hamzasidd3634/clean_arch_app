import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import 'home_event.dart';
import 'home_state.dart';

/// BLoC managing the home screen state.
/// Handles fetching and refreshing posts.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetPostsUseCase getPostsUseCase;

  HomeBloc({required this.getPostsUseCase}) : super(HomeInitial()) {
    on<FetchPostsEvent>(_onFetchPosts);
    on<RefreshPostsEvent>(_onRefreshPosts);
  }

  /// Fetches posts and emits loading → loaded/error states.
  Future<void> _onFetchPosts(
    FetchPostsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());
    await _fetchPosts(emit);
  }

  /// Refreshes posts (same logic, different entry point for pull-to-refresh).
  Future<void> _onRefreshPosts(
    RefreshPostsEvent event,
    Emitter<HomeState> emit,
  ) async {
    await _fetchPosts(emit);
  }

  /// Shared logic for fetching posts from the API.
  Future<void> _fetchPosts(Emitter<HomeState> emit) async {
    try {
      final posts = await getPostsUseCase(NoParams());
      emit(HomeLoaded(posts));
    } on Failure catch (failure) {
      emit(HomeError(failure.message));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
