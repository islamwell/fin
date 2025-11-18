import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/challenge.dart';
import '../models/challenge_model.dart';

/// Abstract class for challenge local data source
abstract class ChallengeLocalDataSource {
  /// Get all challenges for a user
  Future<List<ChallengeModel>> getChallenges(String userId);

  /// Get active challenges for a user
  Future<List<ChallengeModel>> getActiveChallenges(String userId);

  /// Save challenge
  Future<ChallengeModel> saveChallenge(ChallengeModel challenge);

  /// Update challenge
  Future<ChallengeModel> updateChallenge(ChallengeModel challenge);

  /// Delete challenge
  Future<void> deleteChallenge(String challengeId);
}

/// Implementation of challenge local data source
class ChallengeLocalDataSourceImpl implements ChallengeLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String challengesKey = 'challenges';

  ChallengeLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<ChallengeModel>> getChallenges(String userId) async {
    try {
      final jsonString = sharedPreferences.getString(challengesKey);
      if (jsonString == null) return [];

      final List<dynamic> jsonList = json.decode(jsonString);
      final allChallenges = jsonList
          .map((json) =>
              ChallengeModel.fromJson(json as Map<String, dynamic>))
          .toList();

      // Filter by userId
      return allChallenges
          .where((challenge) => challenge.userId == userId)
          .toList();
    } catch (e) {
      throw CacheException('Failed to get challenges: ${e.toString()}');
    }
  }

  @override
  Future<List<ChallengeModel>> getActiveChallenges(String userId) async {
    try {
      final challenges = await getChallenges(userId);
      return challenges
          .where((c) => c.status == ChallengeStatus.active)
          .toList();
    } catch (e) {
      throw CacheException('Failed to get active challenges: ${e.toString()}');
    }
  }

  @override
  Future<ChallengeModel> saveChallenge(ChallengeModel challenge) async {
    try {
      final challenges = await getChallenges(challenge.userId);
      challenges.add(challenge);

      // Save all challenges (across all users)
      final jsonString = sharedPreferences.getString(challengesKey);
      final List<ChallengeModel> allChallenges = jsonString != null
          ? (json.decode(jsonString) as List<dynamic>)
              .map((json) =>
                  ChallengeModel.fromJson(json as Map<String, dynamic>))
              .toList()
          : [];

      allChallenges.add(challenge);

      final jsonList = allChallenges.map((c) => c.toJson()).toList();
      await sharedPreferences.setString(challengesKey, json.encode(jsonList));

      return challenge;
    } catch (e) {
      throw CacheException('Failed to save challenge: ${e.toString()}');
    }
  }

  @override
  Future<ChallengeModel> updateChallenge(ChallengeModel challenge) async {
    try {
      // Get all challenges (from all users)
      final jsonString = sharedPreferences.getString(challengesKey);
      if (jsonString == null) {
        throw CacheException('Challenge not found');
      }

      final List<dynamic> jsonList = json.decode(jsonString);
      final allChallenges = jsonList
          .map((json) =>
              ChallengeModel.fromJson(json as Map<String, dynamic>))
          .toList();

      final index = allChallenges.indexWhere((c) => c.id == challenge.id);
      if (index == -1) {
        throw CacheException('Challenge not found');
      }

      allChallenges[index] = challenge;

      final jsonListUpdated = allChallenges.map((c) => c.toJson()).toList();
      await sharedPreferences.setString(
          challengesKey, json.encode(jsonListUpdated));

      return challenge;
    } catch (e) {
      throw CacheException('Failed to update challenge: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteChallenge(String challengeId) async {
    try {
      final jsonString = sharedPreferences.getString(challengesKey);
      if (jsonString == null) return;

      final List<dynamic> jsonList = json.decode(jsonString);
      final allChallenges = jsonList
          .map((json) =>
              ChallengeModel.fromJson(json as Map<String, dynamic>))
          .toList();

      allChallenges.removeWhere((c) => c.id == challengeId);

      final jsonListUpdated = allChallenges.map((c) => c.toJson()).toList();
      await sharedPreferences.setString(
          challengesKey, json.encode(jsonListUpdated));
    } catch (e) {
      throw CacheException('Failed to delete challenge: ${e.toString()}');
    }
  }
}
