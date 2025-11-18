import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/challenge.dart';

/// Repository interface for challenge operations
abstract class ChallengeRepository {
  /// Get all available challenges
  Future<Either<Failure, List<Challenge>>> getAllChallenges(String userId);

  /// Get active challenges
  Future<Either<Failure, List<Challenge>>> getActiveChallenges(String userId);

  /// Start a new challenge
  Future<Either<Failure, Challenge>> startChallenge(Challenge challenge);

  /// Update challenge progress
  Future<Either<Failure, Challenge>> updateChallenge(Challenge challenge);

  /// Complete a challenge
  Future<Either<Failure, Challenge>> completeChallenge(String challengeId);

  /// Fail a challenge
  Future<Either<Failure, Challenge>> failChallenge(String challengeId);
}
