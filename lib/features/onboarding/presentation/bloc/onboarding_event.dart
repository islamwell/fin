import 'package:equatable/equatable.dart';

/// Base class for all onboarding events
abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object?> get props => [];
}

/// Event to select financial goals
class GoalsSelected extends OnboardingEvent {
  final List<String> goals;

  const GoalsSelected(this.goals);

  @override
  List<Object?> get props => [goals];
}

/// Event to select spending categories
class CategoriesSelected extends OnboardingEvent {
  final List<String> categories;

  const CategoriesSelected(this.categories);

  @override
  List<Object?> get props => [categories];
}

/// Event to complete onboarding
class CompleteOnboardingEvent extends OnboardingEvent {
  final String name;
  final String email;
  final List<String> financialGoals;
  final List<String> selectedCategories;

  const CompleteOnboardingEvent({
    required this.name,
    required this.email,
    required this.financialGoals,
    required this.selectedCategories,
  });

  @override
  List<Object?> get props => [name, email, financialGoals, selectedCategories];
}

/// Event to check onboarding status
class CheckOnboardingStatus extends OnboardingEvent {
  const CheckOnboardingStatus();
}
