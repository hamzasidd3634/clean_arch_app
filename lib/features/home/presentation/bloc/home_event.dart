import 'package:equatable/equatable.dart';

/// Events for the HomeBloc.
abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Event to fetch all posts from the API.
class FetchPostsEvent extends HomeEvent {}

/// Event to refresh posts (pull-to-refresh).
class RefreshPostsEvent extends HomeEvent {}
