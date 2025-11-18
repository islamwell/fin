import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mindful_spend/core/errors/failures.dart';
import 'package:mindful_spend/features/onboarding/domain/entities/user.dart';
import 'package:mindful_spend/features/onboarding/domain/usecases/complete_onboarding.dart';
import 'package:mindful_spend/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:mindful_spend/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:mindful_spend/features/onboarding/presentation/bloc/onboarding_state.dart';

class MockCompleteOnboarding extends Mock implements CompleteOnboarding {}

void main() {
  late OnboardingBloc bloc;
  late MockCompleteOnboarding mockCompleteOnboarding;

  setUp(() {
    mockCompleteOnboarding = MockCompleteOnboarding();
    bloc = OnboardingBloc(completeOnboarding: mockCompleteOnboarding);
  });

  setUpAll(() {
    registerFallbackValue(const CompleteOnboardingParams(
      name: '',
      email: '',
      financialGoals: [],
      selectedCategories: [],
    ));
  });

  tearDown(() {
    bloc.close();
  });

  final tName = 'John Doe';
  final tEmail = 'john@example.com';
  final tGoals = ['Reduce Debt'];
  final tCategories = ['Food & Dining'];

  final tUser = User(
    id: '123',
    name: tName,
    email: tEmail,
    financialGoals: tGoals,
    selectedCategories: tCategories,
    createdAt: DateTime.now(),
  );

  group('OnboardingBloc', () {
    test('initial state should be OnboardingInitial', () {
      expect(bloc.state, const OnboardingInitial());
    });

    group('GoalsSelected', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'should emit OnboardingCategorySelection',
        build: () => bloc,
        act: (bloc) => bloc.add(GoalsSelected(tGoals)),
        expect: () => [
          OnboardingCategorySelection(financialGoals: tGoals),
        ],
      );
    });

    group('CompleteOnboardingEvent', () {
      blocTest<OnboardingBloc, OnboardingState>(
        'should emit [OnboardingLoading, OnboardingComplete] when successful',
        build: () {
          when(() => mockCompleteOnboarding(any()))
              .thenAnswer((_) async => Right(tUser));
          return bloc;
        },
        act: (bloc) => bloc.add(CompleteOnboardingEvent(
          name: tName,
          email: tEmail,
          financialGoals: tGoals,
          selectedCategories: tCategories,
        )),
        expect: () => [
          const OnboardingLoading(),
          OnboardingComplete(tUser),
        ],
        verify: (_) {
          verify(() => mockCompleteOnboarding(any())).called(1);
        },
      );

      blocTest<OnboardingBloc, OnboardingState>(
        'should emit [OnboardingLoading, OnboardingError] when fails',
        build: () {
          when(() => mockCompleteOnboarding(any()))
              .thenAnswer((_) async => const Left(CacheFailure('Failed')));
          return bloc;
        },
        act: (bloc) => bloc.add(CompleteOnboardingEvent(
          name: tName,
          email: tEmail,
          financialGoals: tGoals,
          selectedCategories: tCategories,
        )),
        expect: () => [
          const OnboardingLoading(),
          const OnboardingError('Failed'),
        ],
      );
    });
  });
}
