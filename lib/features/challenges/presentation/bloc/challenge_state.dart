import 'package:equatable/equatable.dart';

import '../../domain/entities/challenge.dart';

/// Base class for all challenge states
abstract class ChallengeState extends Equatable {
  const ChallengeState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ChallengeInitial extends ChallengeState {
  const ChallengeInitial();
}

/// Loading state
class ChallengeLoading extends ChallengeState {
  const ChallengeLoading();
}

/// Loaded state
class ChallengesLoaded extends ChallengeState {
  final List<Challenge> challenges;
  final List<Challenge> activeChallenges;

  const ChallengesLoaded({
    required this.challenges,
    required this.activeChallenges,
  });

  @override
  List<Object?> get props => [challenges, activeChallenges];
}

/// Challenge started state
class ChallengeStarted extends ChallengeState {
  final Challenge challenge;

  const ChallengeStarted(this.challenge);

  @override
  List<Object?> get props => [challenge];
}

/// Challenge updated state
class ChallengeUpdated extends ChallengeState {
  final Challenge challenge;

  const ChallengeUpdated(this.challenge);

  @override
  List<Object?> get props => [challenge];
}

/// Challenge completed state
class ChallengeCompleted extends ChallengeState {
  final Challenge challenge;

  const ChallengeCompleted(this.challenge);

  @override
  List<Object?> get props => [challenge];
}

/// Error state
class ChallengeError extends ChallengeState {
  final String message;

  const ChallengeError(this.message);

  @override
  List<Object?> get props => [message];
}
