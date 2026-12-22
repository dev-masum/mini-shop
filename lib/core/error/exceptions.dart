/// Base class for expected infrastructure exceptions in the Data layer.
/// Never let these escape past Repository implementations.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'No internet connection. Please check your network.',
  ]);
}

final class ServerException extends AppException {
  const ServerException(
    super.message, {
    this.statusCode,
  });

  final int? statusCode;

  @override
  String toString() => 'ServerException($statusCode): $message';
}

final class CacheException extends AppException {
  const CacheException([
    super.message = 'Unable to read or save local data.',
  ]);
}

