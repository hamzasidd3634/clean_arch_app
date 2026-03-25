import 'package:equatable/equatable.dart';

/// Abstract base class for all use cases in the application.
///
/// [Type] is the return type of the use case.
/// [Params] is the parameter type required by the use case.
///
/// Usage:
/// ```dart
/// class GetUser extends UseCase<User, String> {
///   Future<User> call(String userId) { ... }
/// }
/// ```
abstract class UseCase<ReturnType, Params> {
  Future<ReturnType> call(Params params);
}

/// Used when a use case does not require any parameters.
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
