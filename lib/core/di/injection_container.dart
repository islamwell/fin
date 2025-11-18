import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Presentation (BLoC)
import '../../features/onboarding/presentation/bloc/onboarding_bloc.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../../features/challenges/presentation/bloc/challenge_bloc.dart';

// Domain (Use Cases)
import '../../features/onboarding/domain/usecases/complete_onboarding.dart';
import '../../features/dashboard/domain/usecases/get_dashboard_data.dart';
import '../../features/challenges/domain/usecases/get_challenges.dart';
import '../../features/challenges/domain/usecases/start_challenge.dart';

// Data (Repositories)
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../../features/dashboard/domain/repositories/dashboard_repository.dart';
import '../../features/challenges/data/repositories/challenge_repository_impl.dart';
import '../../features/challenges/domain/repositories/challenge_repository.dart';

// Data Sources
import '../../features/onboarding/data/datasources/onboarding_local_data_source.dart';
import '../../features/dashboard/data/datasources/dashboard_local_data_source.dart';
import '../../features/challenges/data/datasources/challenge_local_data_source.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features

  // ====================
  // Onboarding
  // ====================
  // Bloc
  sl.registerFactory(
    () => OnboardingBloc(completeOnboarding: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => CompleteOnboarding(sl()));

  // Repository
  sl.registerLazySingleton<OnboardingRepository>(
    () => OnboardingRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<OnboardingLocalDataSource>(
    () => OnboardingLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // ====================
  // Dashboard
  // ====================
  // Bloc
  sl.registerFactory(
    () => DashboardBloc(getDashboardData: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetDashboardData(sl()));

  // Repository
  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<DashboardLocalDataSource>(
    () => DashboardLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // ====================
  // Challenges
  // ====================
  // Bloc
  sl.registerFactory(
    () => ChallengeBloc(
      getChallenges: sl(),
      startChallenge: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetChallenges(sl()));
  sl.registerLazySingleton(() => StartChallenge(sl()));

  // Repository
  sl.registerLazySingleton<ChallengeRepository>(
    () => ChallengeRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ChallengeLocalDataSource>(
    () => ChallengeLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! Core
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}
