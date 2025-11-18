import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/challenge.dart';
import '../../domain/repositories/challenge_repository.dart';
import '../datasources/challenge_local_data_source.dart';
import '../models/challenge_model.dart';

class ChallengeRepositoryImpl implements ChallengeRepository {
  final ChallengeLocalDataSource localDataSource;

  ChallengeRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Challenge>>> getAllChallenges(
      String userId) async {
    try {
      final challenges = await localDataSource.getChallenges(userId);
      return Right(challenges.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Challenge>>> getActiveChallenges(
      String userId) async {
    try {
      final challenges = await localDataSource.getActiveChallenges(userId);
      return Right(challenges.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Challenge>> startChallenge(Challenge challenge) async {
    try {
      final model = ChallengeModel.fromEntity(challenge);
      final saved = await localDataSource.saveChallenge(model);
      return Right(saved.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Challenge>> updateChallenge(
      Challenge challenge) async {
    try {
      final model = ChallengeModel.fromEntity(challenge);
      final updated = await localDataSource.updateChallenge(model);
      return Right(updated.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Challenge>> completeChallenge(
      String challengeId) async {
    try {
      // This would need to fetch the challenge first, update it, then save
      // For simplicity, returning a failure for now
      return const Left(
          UnexpectedFailure('Complete challenge not implemented'));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Challenge>> failChallenge(String challengeId) async {
    try {
      // This would need to fetch the challenge first, update it, then save
      // For simplicity, returning a failure for now
      return const Left(UnexpectedFailure('Fail challenge not implemented'));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
