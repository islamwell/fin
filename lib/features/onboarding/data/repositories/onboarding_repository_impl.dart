import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_local_data_source.dart';
import '../models/user_model.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource localDataSource;
  final Uuid uuid = const Uuid();

  OnboardingRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, User>> completeOnboarding({
    required String name,
    required String email,
    required List<String> financialGoals,
    required List<String> selectedCategories,
  }) async {
    try {
      final now = DateTime.now();
      final user = UserModel(
        id: uuid.v4(),
        name: name,
        email: email,
        financialGoals: financialGoals,
        selectedCategories: selectedCategories,
        isPremium: false,
        createdAt: now,
        updatedAt: now,
      );

      final savedUser = await localDataSource.saveUser(user);
      await localDataSource.setOnboardingComplete();

      return Right(savedUser.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isOnboardingComplete() async {
    try {
      final isComplete = await localDataSource.isOnboardingComplete();
      return Right(isComplete);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User?>> getCurrentUser() async {
    try {
      final user = await localDataSource.getUser();
      return Right(user?.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
