import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/challenge.dart';

part 'challenge_model.g.dart';

@JsonSerializable()
class ChallengeModel extends Challenge {
  const ChallengeModel({
    required super.id,
    required super.userId,
    required super.title,
    required super.description,
    required super.type,
    required super.category,
    super.targetAmount,
    required super.durationDays,
    required super.startDate,
    required super.endDate,
    required super.status,
    super.currentProgress,
    required super.targetProgress,
    super.iconName,
    super.colorCode,
    super.metadata,
    required super.createdAt,
    super.updatedAt,
    super.completedAt,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChallengeModelToJson(this);

  factory ChallengeModel.fromEntity(Challenge challenge) {
    return ChallengeModel(
      id: challenge.id,
      userId: challenge.userId,
      title: challenge.title,
      description: challenge.description,
      type: challenge.type,
      category: challenge.category,
      targetAmount: challenge.targetAmount,
      durationDays: challenge.durationDays,
      startDate: challenge.startDate,
      endDate: challenge.endDate,
      status: challenge.status,
      currentProgress: challenge.currentProgress,
      targetProgress: challenge.targetProgress,
      iconName: challenge.iconName,
      colorCode: challenge.colorCode,
      metadata: challenge.metadata,
      createdAt: challenge.createdAt,
      updatedAt: challenge.updatedAt,
      completedAt: challenge.completedAt,
    );
  }

  Challenge toEntity() {
    return Challenge(
      id: id,
      userId: userId,
      title: title,
      description: description,
      type: type,
      category: category,
      targetAmount: targetAmount,
      durationDays: durationDays,
      startDate: startDate,
      endDate: endDate,
      status: status,
      currentProgress: currentProgress,
      targetProgress: targetProgress,
      iconName: iconName,
      colorCode: colorCode,
      metadata: metadata,
      createdAt: createdAt,
      updatedAt: updatedAt,
      completedAt: completedAt,
    );
  }
}
