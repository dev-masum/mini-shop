import 'package:equatable/equatable.dart';

/// Domain-level failure types returned inside [Result] from Repositories.
sealed class Failure extends Equatable {
  const Failure(this.message);

  const factory Failure.network({String message}) = NetworkFailure;

  const factory Failure.server({
    required String message,
    int? statusCode,
  }) = ServerFailure;

  const factory Failure.cache({String message}) = CacheFailure;

  const factory Failure.unexpected({String message}) = UnexpectedFailure;

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NetworkFailure extends Failure {
  const NetworkFailure({
    String message =
        'No internet connection. Please check your network and try again.',
  }) : super(message);
}

final class ServerFailure extends Failure {
  const ServerFailure({
    required String message,
    this.statusCode,
  }) : super(message);

  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

final class CacheFailure extends Failure {
  const CacheFailure({
    String message = 'Could not access local storage.',
  }) : super(message);
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    String message = 'Something went wrong. Please try again.',
  }) : super(message);
}
