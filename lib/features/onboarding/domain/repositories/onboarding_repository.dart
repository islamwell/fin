import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

/// Repository interface for onboarding operations
abstract class OnboardingRepository {
  /// Complete onboarding and save user data
  Future<Either<Failure, User>> completeOnboarding({
    required String name,
    required String email,
    required List<String> financialGoals,
    required List<String> selectedCategories,
  });

  /// Check if onboarding is complete
  Future<Either<Failure, bool>> isOnboardingComplete();

  /// Get current user
  Future<Either<Failure, User?>> getCurrentUser();
}
