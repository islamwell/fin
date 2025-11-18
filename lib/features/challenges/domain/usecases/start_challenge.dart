import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/challenge.dart';
import '../repositories/challenge_repository.dart';

/// Use case for starting a challenge
class StartChallenge implements UseCase<Challenge, StartChallengeParams> {
  final ChallengeRepository repository;

  StartChallenge(this.repository);

  @override
  Future<Either<Failure, Challenge>> call(StartChallengeParams params) async {
    // Validate
    if (params.challenge.userId.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }
    if (params.challenge.title.isEmpty) {
      return const Left(ValidationFailure('Challenge title cannot be empty'));
    }
    if (params.challenge.durationDays < 1) {
      return const Left(
          ValidationFailure('Challenge duration must be at least 1 day'));
    }

    return await repository.startChallenge(params.challenge);
  }
}

class StartChallengeParams extends Equatable {
  final Challenge challenge;

  const StartChallengeParams({required this.challenge});

  @override
  List<Object?> get props => [challenge];
}
