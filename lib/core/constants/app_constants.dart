/// Application-wide constants
class AppConstants {
  // App Info
  static const String appName = 'Mindful Spend';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String userBoxName = 'user_box';
  static const String transactionBoxName = 'transaction_box';
  static const String challengeBoxName = 'challenge_box';
  static const String settingsBoxName = 'settings_box';
  static const String isOnboardingCompleteKey = 'is_onboarding_complete';
  static const String userIdKey = 'user_id';
  static const String isPremiumKey = 'is_premium';

  // API
  static const String baseUrl = 'https://api.mindfulspend.com';
  static const int apiTimeout = 30000; // 30 seconds

  // Monetization
  static const double premiumMonthlyPrice = 4.99;
  static const int freeMaxActiveChallenges = 1;
  static const int premiumMaxActiveChallenges = 100;

  // UI
  static const int dashboardWeekDays = 7;
  static const int maxRecentTransactions = 10;
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 2);

  // Validation
  static const double minTransactionAmount = 0.01;
  static const double maxTransactionAmount = 999999.99;
  static const int maxCategoryNameLength = 50;
  static const int maxTransactionNoteLength = 200;
  static const int minChallengeDuration = 1;
  static const int maxChallengeDuration = 365;

  // Default Categories
  static const List<String> defaultCategories = [
    'Food & Dining',
    'Shopping',
    'Transportation',
    'Entertainment',
    'Bills & Utilities',
    'Healthcare',
    'Education',
    'Travel',
    'Groceries',
    'Personal Care',
    'Other',
  ];

  // Sentiments
  static const List<String> transactionSentiments = [
    'Guilty Pleasure',
    'Necessary',
    'Investment',
    'Regret',
    'Happy',
    'Neutral',
  ];

  // Challenge Types
  static const String challengeTypeNoSpend = 'no_spend';
  static const String challengeTypeRoundUp = 'round_up';
  static const String challengeTypeBudget = 'budget';
  static const String challengeTypeSavingsStreak = 'savings_streak';

  // Notifications
  static const String notificationChannelId = 'mindful_spend_notifications';
  static const String notificationChannelName = 'Mindful Spend';
}
