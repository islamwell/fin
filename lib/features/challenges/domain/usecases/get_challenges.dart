import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/challenge.dart';
import '../repositories/challenge_repository.dart';

/// Use case for getting all challenges
class GetChallenges implements UseCase<List<Challenge>, GetChallengesParams> {
  final ChallengeRepository repository;

  GetChallenges(this.repository);

  @override
  Future<Either<Failure, List<Challenge>>> call(
      GetChallengesParams params) async {
    if (params.userId.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }

    if (params.activeOnly) {
      return await repository.getActiveChallenges(params.userId);
    }

    return await repository.getAllChallenges(params.userId);
  }
}

class GetChallengesParams extends Equatable {
  final String userId;
  final bool activeOnly;

  const GetChallengesParams({
    required this.userId,
    this.activeOnly = false,
  });

  @override
  List<Object?> get props => [userId, activeOnly];
}
