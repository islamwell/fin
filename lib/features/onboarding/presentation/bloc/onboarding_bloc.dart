import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/complete_onboarding.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

/// BLoC for managing onboarding flow
class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final CompleteOnboarding completeOnboarding;

  // Temporary storage for multi-step onboarding
  List<String> _selectedGoals = [];
  List<String> _selectedCategories = [];

  OnboardingBloc({
    required this.completeOnboarding,
  }) : super(const OnboardingInitial()) {
    on<GoalsSelected>(_onGoalsSelected);
    on<CategoriesSelected>(_onCategoriesSelected);
    on<CompleteOnboardingEvent>(_onCompleteOnboarding);
  }

  void _onGoalsSelected(
    GoalsSelected event,
    Emitter<OnboardingState> emit,
  ) {
    _selectedGoals = event.goals;
    emit(OnboardingCategorySelection(financialGoals: _selectedGoals));
  }

  void _onCategoriesSelected(
    CategoriesSelected event,
    Emitter<OnboardingState> emit,
  ) {
    _selectedCategories = event.categories;
  }

  Future<void> _onCompleteOnboarding(
    CompleteOnboardingEvent event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(const OnboardingLoading());

    final params = CompleteOnboardingParams(
      name: event.name,
      email: event.email,
      financialGoals: event.financialGoals,
      selectedCategories: event.selectedCategories,
    );

    final result = await completeOnboarding(params);

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (user) {
        _selectedGoals = [];
        _selectedCategories = [];
        emit(OnboardingComplete(user));
      },
    );
  }
}
