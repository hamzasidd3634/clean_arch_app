import 'package:equatable/equatable.dart';

/// Domain entity representing a post.
/// This is a pure business object with no framework dependencies.
class Post extends Equatable {
  final int id;
  final int userId;
  final String title;
  final String body;

  const Post({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  @override
  List<Object?> get props => [id, userId, title, body];
}
