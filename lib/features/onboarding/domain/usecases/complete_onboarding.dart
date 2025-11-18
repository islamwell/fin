import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user.dart';
import '../repositories/onboarding_repository.dart';

/// Use case for completing onboarding
class CompleteOnboarding implements UseCase<User, CompleteOnboardingParams> {
  final OnboardingRepository repository;

  CompleteOnboarding(this.repository);

  @override
  Future<Either<Failure, User>> call(CompleteOnboardingParams params) async {
    // Validate input
    if (params.name.isEmpty) {
      return const Left(ValidationFailure('Name cannot be empty'));
    }
    if (params.email.isEmpty || !_isValidEmail(params.email)) {
      return const Left(ValidationFailure('Invalid email address'));
    }
    if (params.financialGoals.isEmpty) {
      return const Left(
          ValidationFailure('At least one financial goal is required'));
    }
    if (params.selectedCategories.isEmpty) {
      return const Left(
          ValidationFailure('At least one category must be selected'));
    }

    return await repository.completeOnboarding(
      name: params.name,
      email: params.email,
      financialGoals: params.financialGoals,
      selectedCategories: params.selectedCategories,
    );
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}

class CompleteOnboardingParams extends Equatable {
  final String name;
  final String email;
  final List<String> financialGoals;
  final List<String> selectedCategories;

  const CompleteOnboardingParams({
    required this.name,
    required this.email,
    required this.financialGoals,
    required this.selectedCategories,
  });

  @override
  List<Object?> get props => [name, email, financialGoals, selectedCategories];
}
