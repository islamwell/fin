import 'package:equatable/equatable.dart';

/// Base class for all failures in the application.
///
/// Failures represent expected errors that can occur during the execution of use cases.
/// They are part of the business logic and should be handled gracefully.
abstract class Failure extends Equatable {
  final String message;
  final List<dynamic> properties;

  const Failure(this.message, [this.properties = const <dynamic>[]]);

  @override
  List<Object?> get props => [message, ...properties];
}

/// Failure that occurs when there's no internet connection
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No internet connection'])
      : super(message);
}

/// Failure that occurs when the server returns an error
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Server error occurred'])
      : super(message);
}

/// Failure that occurs when there's an error accessing local storage
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Failed to access local storage'])
      : super(message);
}

/// Failure that occurs when input validation fails
class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'Validation failed'])
      : super(message);
}

/// Failure that occurs when authentication fails
class AuthenticationFailure extends Failure {
  const AuthenticationFailure([String message = 'Authentication failed'])
      : super(message);
}

/// Failure that occurs when authorization fails
class AuthorizationFailure extends Failure {
  const AuthorizationFailure([String message = 'Not authorized'])
      : super(message);
}

/// Generic failure for unexpected errors
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([String message = 'An unexpected error occurred'])
      : super(message);
}
