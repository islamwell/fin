/// Base class for all exceptions in the application.
///
/// Exceptions represent unexpected errors that occur at the data layer.
/// They should be caught and converted to Failures by repositories.
class AppException implements Exception {
  final String message;

  AppException(this.message);

  @override
  String toString() => message;
}

/// Exception thrown when there's a server error
class ServerException extends AppException {
  ServerException([String message = 'Server error occurred']) : super(message);
}

/// Exception thrown when there's a cache error
class CacheException extends AppException {
  CacheException([String message = 'Cache error occurred']) : super(message);
}

/// Exception thrown when there's a network error
class NetworkException extends AppException {
  NetworkException([String message = 'Network error occurred'])
      : super(message);
}

/// Exception thrown when authentication fails
class AuthenticationException extends AppException {
  AuthenticationException([String message = 'Authentication failed'])
      : super(message);
}

/// Exception thrown when authorization fails
class AuthorizationException extends AppException {
  AuthorizationException([String message = 'Not authorized']) : super(message);
}

/// Exception thrown when validation fails
class ValidationException extends AppException {
  ValidationException([String message = 'Validation failed']) : super(message);
}
