import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mindful_spend/core/errors/failures.dart';
import 'package:mindful_spend/features/onboarding/domain/entities/user.dart';
import 'package:mindful_spend/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:mindful_spend/features/onboarding/domain/usecases/complete_onboarding.dart';

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

void main() {
  late CompleteOnboarding usecase;
  late MockOnboardingRepository mockRepository;

  setUp(() {
    mockRepository = MockOnboardingRepository();
    usecase = CompleteOnboarding(mockRepository);
  });

  final tName = 'John Doe';
  final tEmail = 'john@example.com';
  final tGoals = ['Reduce Debt', 'Build Emergency Fund'];
  final tCategories = ['Food & Dining', 'Shopping'];

  final tUser = User(
    id: '123',
    name: tName,
    email: tEmail,
    financialGoals: tGoals,
    selectedCategories: tCategories,
    createdAt: DateTime.now(),
  );

  group('CompleteOnboarding', () {
    test('should return User when onboarding is completed successfully',
        () async {
      // arrange
      when(() => mockRepository.completeOnboarding(
            name: any(named: 'name'),
            email: any(named: 'email'),
            financialGoals: any(named: 'financialGoals'),
            selectedCategories: any(named: 'selectedCategories'),
          )).thenAnswer((_) async => Right(tUser));

      // act
      final result = await usecase(CompleteOnboardingParams(
        name: tName,
        email: tEmail,
        financialGoals: tGoals,
        selectedCategories: tCategories,
      ));

      // assert
      expect(result, Right(tUser));
      verify(() => mockRepository.completeOnboarding(
            name: tName,
            email: tEmail,
            financialGoals: tGoals,
            selectedCategories: tCategories,
          )).called(1);
    });

    test('should return ValidationFailure when name is empty', () async {
      // act
      final result = await usecase(CompleteOnboardingParams(
        name: '',
        email: tEmail,
        financialGoals: tGoals,
        selectedCategories: tCategories,
      ));

      // assert
      expect(result, const Left(ValidationFailure('Name cannot be empty')));
      verifyNever(() => mockRepository.completeOnboarding(
            name: any(named: 'name'),
            email: any(named: 'email'),
            financialGoals: any(named: 'financialGoals'),
            selectedCategories: any(named: 'selectedCategories'),
          ));
    });

    test('should return ValidationFailure when email is invalid', () async {
      // act
      final result = await usecase(CompleteOnboardingParams(
        name: tName,
        email: 'invalid-email',
        financialGoals: tGoals,
        selectedCategories: tCategories,
      ));

      // assert
      expect(result, const Left(ValidationFailure('Invalid email address')));
      verifyNever(() => mockRepository.completeOnboarding(
            name: any(named: 'name'),
            email: any(named: 'email'),
            financialGoals: any(named: 'financialGoals'),
            selectedCategories: any(named: 'selectedCategories'),
          ));
    });

    test('should return ValidationFailure when goals list is empty', () async {
      // act
      final result = await usecase(CompleteOnboardingParams(
        name: tName,
        email: tEmail,
        financialGoals: [],
        selectedCategories: tCategories,
      ));

      // assert
      expect(
        result,
        const Left(
            ValidationFailure('At least one financial goal is required')),
      );
    });

    test('should return ValidationFailure when categories list is empty',
        () async {
      // act
      final result = await usecase(CompleteOnboardingParams(
        name: tName,
        email: tEmail,
        financialGoals: tGoals,
        selectedCategories: [],
      ));

      // assert
      expect(
        result,
        const Left(
            ValidationFailure('At least one category must be selected')),
      );
    });
  });
}
