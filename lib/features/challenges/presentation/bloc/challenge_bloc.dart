import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/challenge.dart';
import '../../domain/usecases/get_challenges.dart';
import '../../domain/usecases/start_challenge.dart';
import 'challenge_event.dart';
import 'challenge_state.dart';

/// BLoC for managing challenges
class ChallengeBloc extends Bloc<ChallengeEvent, ChallengeState> {
  final GetChallenges getChallenges;
  final StartChallenge startChallenge;

  ChallengeBloc({
    required this.getChallenges,
    required this.startChallenge,
  }) : super(const ChallengeInitial()) {
    on<LoadChallenges>(_onLoadChallenges);
    on<StartChallengeEvent>(_onStartChallenge);
    on<RefreshChallenges>(_onRefreshChallenges);
  }

  Future<void> _onLoadChallenges(
    LoadChallenges event,
    Emitter<ChallengeState> emit,
  ) async {
    emit(const ChallengeLoading());

    final params = GetChallengesParams(
      userId: event.userId,
      activeOnly: false,
    );
    final result = await getChallenges(params);

    result.fold(
      (failure) => emit(ChallengeError(failure.message)),
      (challenges) {
        final activeChallenges = challenges
            .where((c) => c.status == ChallengeStatus.active)
            .toList();
        emit(ChallengesLoaded(
          challenges: challenges,
          activeChallenges: activeChallenges,
        ));
      },
    );
  }

  Future<void> _onStartChallenge(
    StartChallengeEvent event,
    Emitter<ChallengeState> emit,
  ) async {
    final params = StartChallengeParams(challenge: event.challenge);
    final result = await startChallenge(params);

    result.fold(
      (failure) => emit(ChallengeError(failure.message)),
      (challenge) => emit(ChallengeStarted(challenge)),
    );
  }

  Future<void> _onRefreshChallenges(
    RefreshChallenges event,
    Emitter<ChallengeState> emit,
  ) async {
    final params = GetChallengesParams(userId: event.userId);
    final result = await getChallenges(params);

    result.fold(
      (failure) => emit(ChallengeError(failure.message)),
      (challenges) {
        final activeChallenges = challenges
            .where((c) => c.status == ChallengeStatus.active)
            .toList();
        emit(ChallengesLoaded(
          challenges: challenges,
          activeChallenges: activeChallenges,
        ));
      },
    );
  }
}
