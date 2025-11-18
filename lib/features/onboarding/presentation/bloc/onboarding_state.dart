import 'package:equatable/equatable.dart';

import '../../domain/entities/user.dart';

/// Base class for all onboarding states
abstract class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class OnboardingInitial extends OnboardingState {
  const OnboardingInitial();
}

/// Loading state
class OnboardingLoading extends OnboardingState {
  const OnboardingLoading();
}

/// Goal selection state
class OnboardingGoalSelection extends OnboardingState {
  final List<String> selectedGoals;

  const OnboardingGoalSelection({this.selectedGoals = const []});

  @override
  List<Object?> get props => [selectedGoals];
}

/// Category selection state
class OnboardingCategorySelection extends OnboardingState {
  final List<String> selectedCategories;
  final List<String> financialGoals;

  const OnboardingCategorySelection({
    this.selectedCategories = const [],
    required this.financialGoals,
  });

  @override
  List<Object?> get props => [selectedCategories, financialGoals];
}

/// Onboarding complete state
class OnboardingComplete extends OnboardingState {
  final User user;

  const OnboardingComplete(this.user);

  @override
  List<Object?> get props => [user];
}

/// Onboarding error state
class OnboardingError extends OnboardingState {
  final String message;

  const OnboardingError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Onboarding already complete state
class OnboardingAlreadyComplete extends OnboardingState {
  const OnboardingAlreadyComplete();
}
