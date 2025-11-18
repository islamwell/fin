import 'package:equatable/equatable.dart';

/// Challenge entity representing a savings/spending challenge
class Challenge extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String type; // 'no_spend', 'round_up', 'budget', 'savings_streak'
  final String category; // Which spending category this applies to
  final double? targetAmount; // For budget/savings challenges
  final int durationDays;
  final DateTime startDate;
  final DateTime endDate;
  final ChallengeStatus status;
  final double currentProgress;
  final double targetProgress;
  final String? iconName; // For UI display
  final String? colorCode; // Hex color for UI
  final Map<String, dynamic> metadata; // Additional challenge-specific data
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;

  const Challenge({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.type,
    required this.category,
    this.targetAmount,
    required this.durationDays,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.currentProgress = 0.0,
    required this.targetProgress,
    this.iconName,
    this.colorCode,
    this.metadata = const {},
    required this.createdAt,
    this.updatedAt,
    this.completedAt,
  });

  /// Calculate progress percentage (0-100)
  double get progressPercentage {
    if (targetProgress == 0) return 0;
    return (currentProgress / targetProgress * 100).clamp(0, 100);
  }

  /// Check if challenge is active
  bool get isActive => status == ChallengeStatus.active;

  /// Check if challenge is completed
  bool get isCompleted => status == ChallengeStatus.completed;

  /// Check if challenge has failed
  bool get isFailed => status == ChallengeStatus.failed;

  /// Days remaining in challenge
  int get daysRemaining {
    final now = DateTime.now();
    if (now.isAfter(endDate)) return 0;
    return endDate.difference(now).inDays;
  }

  /// Days elapsed in challenge
  int get daysElapsed {
    final now = DateTime.now();
    final elapsed = now.difference(startDate).inDays;
    return elapsed.clamp(0, durationDays);
  }

  Challenge copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? type,
    String? category,
    double? targetAmount,
    int? durationDays,
    DateTime? startDate,
    DateTime? endDate,
    ChallengeStatus? status,
    double? currentProgress,
    double? targetProgress,
    String? iconName,
    String? colorCode,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
  }) {
    return Challenge(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      category: category ?? this.category,
      targetAmount: targetAmount ?? this.targetAmount,
      durationDays: durationDays ?? this.durationDays,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      currentProgress: currentProgress ?? this.currentProgress,
      targetProgress: targetProgress ?? this.targetProgress,
      iconName: iconName ?? this.iconName,
      colorCode: colorCode ?? this.colorCode,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        title,
        description,
        type,
        category,
        targetAmount,
        durationDays,
        startDate,
        endDate,
        status,
        currentProgress,
        targetProgress,
        iconName,
        colorCode,
        metadata,
        createdAt,
        updatedAt,
        completedAt,
      ];
}

/// Enum for challenge status
enum ChallengeStatus {
  active,
  completed,
  failed,
  paused,
}

/// Extension for ChallengeStatus
extension ChallengeStatusExtension on ChallengeStatus {
  String get displayName {
    switch (this) {
      case ChallengeStatus.active:
        return 'Active';
      case ChallengeStatus.completed:
        return 'Completed';
      case ChallengeStatus.failed:
        return 'Failed';
      case ChallengeStatus.paused:
        return 'Paused';
    }
  }

  String toJson() => name;

  static ChallengeStatus fromJson(String json) {
    return ChallengeStatus.values.firstWhere(
      (e) => e.name == json,
      orElse: () => ChallengeStatus.active,
    );
  }
}
