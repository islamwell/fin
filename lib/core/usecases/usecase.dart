import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../errors/failures.dart';

/// Base class for all use cases in the application.
///
/// Use cases represent the business logic of the application.
/// They are called by the presentation layer (BLoC) and interact with repositories.
///
/// Type [Type] - The return type of the use case
/// Type [Params] - The parameters required by the use case
abstract class UseCase<Type, Params> {
  /// Executes the use case with the given [params]
  /// Returns Either a [Failure] or the expected [Type]
  Future<Either<Failure, Type>> call(Params params);
}

/// Use case that doesn't require any parameters
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
