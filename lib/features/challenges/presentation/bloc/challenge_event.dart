import 'package:equatable/equatable.dart';

import '../../domain/entities/challenge.dart';

/// Base class for all challenge events
abstract class ChallengeEvent extends Equatable {
  const ChallengeEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load all challenges
class LoadChallenges extends ChallengeEvent {
  final String userId;
  final bool activeOnly;

  const LoadChallenges({
    required this.userId,
    this.activeOnly = false,
  });

  @override
  List<Object?> get props => [userId, activeOnly];
}

/// Event to start a new challenge
class StartChallengeEvent extends ChallengeEvent {
  final Challenge challenge;

  const StartChallengeEvent(this.challenge);

  @override
  List<Object?> get props => [challenge];
}

/// Event to update challenge progress
class UpdateChallengeProgress extends ChallengeEvent {
  final String challengeId;
  final double newProgress;

  const UpdateChallengeProgress({
    required this.challengeId,
    required this.newProgress,
  });

  @override
  List<Object?> get props => [challengeId, newProgress];
}

/// Event to complete a challenge
class CompleteChallengeEvent extends ChallengeEvent {
  final String challengeId;

  const CompleteChallengeEvent(this.challengeId);

  @override
  List<Object?> get props => [challengeId];
}

/// Event to refresh challenges
class RefreshChallenges extends ChallengeEvent {
  final String userId;

  const RefreshChallenges(this.userId);

  @override
  List<Object?> get props => [userId];
}
