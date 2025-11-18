import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

/// Abstract class for onboarding local data source
abstract class OnboardingLocalDataSource {
  /// Save user to local storage
  Future<UserModel> saveUser(UserModel user);

  /// Get user from local storage
  Future<UserModel?> getUser();

  /// Mark onboarding as complete
  Future<void> setOnboardingComplete();

  /// Check if onboarding is complete
  Future<bool> isOnboardingComplete();
}

/// Implementation of onboarding local data source
class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  final SharedPreferences sharedPreferences;
  final Uuid uuid = const Uuid();

  OnboardingLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<UserModel> saveUser(UserModel user) async {
    try {
      final jsonString = json.encode(user.toJson());
      await sharedPreferences.setString('current_user', jsonString);
      await sharedPreferences.setString(AppConstants.userIdKey, user.id);
      return user;
    } catch (e) {
      throw CacheException('Failed to save user: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final jsonString = sharedPreferences.getString('current_user');
      if (jsonString == null) return null;

      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      return UserModel.fromJson(jsonMap);
    } catch (e) {
      throw CacheException('Failed to get user: ${e.toString()}');
    }
  }

  @override
  Future<void> setOnboardingComplete() async {
    try {
      await sharedPreferences.setBool(
          AppConstants.isOnboardingCompleteKey, true);
    } catch (e) {
      throw CacheException(
          'Failed to set onboarding complete: ${e.toString()}');
    }
  }

  @override
  Future<bool> isOnboardingComplete() async {
    try {
      return sharedPreferences.getBool(AppConstants.isOnboardingCompleteKey) ??
          false;
    } catch (e) {
      throw CacheException(
          'Failed to check onboarding status: ${e.toString()}');
    }
  }
}
