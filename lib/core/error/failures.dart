import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Domain-level failure types returned inside [Result] from Repositories.
@freezed
sealed class Failure with _$Failure {
  const factory Failure.network({
    @Default('No internet connection. Please check your network and try again.')
    String message,
  }) = NetworkFailure;

  const factory Failure.server({
    required String message,
    int? statusCode,
  }) = ServerFailure;

  const factory Failure.cache({
    @Default('Could not access local storage.') String message,
  }) = CacheFailure;

  const factory Failure.unexpected({
    @Default('Something went wrong. Please try again.') String message,
  }) = UnexpectedFailure;
}

