# Mindful Spend 💰

A personal finance mobile application that uses behavioral science and AI to help users understand and improve their spending habits through gamification and actionable insights.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

## 🎯 Overview

**Mindful Spend** goes beyond traditional finance tracking apps by focusing on **behavior modification** rather than passive transaction monitoring. Through interactive gamified challenges, AI-powered insights, and behavioral cues, users develop healthier financial habits.

### Key Features

- ✅ **Behavioral Onboarding**: Personalized setup based on financial goals and spending categories
- 📊 **Smart Dashboard**: Weekly/monthly spending overview with actionable insights
- 🏆 **Gamified Challenges**: Interactive savings challenges (No-Spend Weekend, Round-Up Savings, etc.)
- 💳 **Transaction Tracking**: Manual entry with AI-powered categorization
- 📈 **Analytics**: Spending trends, category breakdowns, and behavioral insights
- 🎨 **Beautiful UI**: Clean, modern design with smooth animations
- 🌙 **Dark Mode**: Easy on the eyes (coming soon)

## 🏗️ Architecture

This project follows **Clean Architecture** principles with the **BLoC pattern** for state management, ensuring:

- Clear separation of concerns
- Testability
- Scalability
- Maintainability

### Project Structure

```
lib/
├── core/                           # Shared utilities and base classes
│   ├── constants/                  # App-wide constants
│   ├── di/                         # Dependency injection
│   ├── errors/                     # Error handling (failures, exceptions)
│   ├── themes/                     # App theme and design system
│   ├── usecases/                   # Base use case class
│   └── widgets/                    # Reusable widgets
│
├── features/                       # Feature modules
│   ├── onboarding/
│   │   ├── data/
│   │   │   ├── datasources/       # Local/remote data sources
│   │   │   ├── models/            # Data models with JSON serialization
│   │   │   └── repositories/      # Repository implementations
│   │   ├── domain/
│   │   │   ├── entities/          # Business objects
│   │   │   ├── repositories/      # Repository interfaces
│   │   │   └── usecases/          # Business logic
│   │   └── presentation/
│   │       ├── bloc/              # BLoC (events, states, bloc)
│   │       ├── pages/             # UI screens
│   │       └── widgets/           # Feature-specific widgets
│   │
│   ├── dashboard/                  # Same structure as onboarding
│   ├── challenges/
│   └── ...
│
└── main.dart                       # App entry point
```

### Technology Stack

- **Framework**: Flutter 3.x
- **Language**: Dart 3.x
- **State Management**: flutter_bloc
- **Dependency Injection**: get_it
- **Local Storage**: shared_preferences, hive
- **Functional Programming**: dartz
- **Testing**: flutter_test, bloc_test, mocktail
- **Code Generation**: json_serializable, build_runner

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0 or higher
- Dart SDK 3.0 or higher
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**

```bash
git clone https://github.com/yourusername/mindful_spend.git
cd mindful_spend
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Generate code (for JSON serialization)**

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Run the app**

```bash
# Debug mode
flutter run

# Release mode
flutter run --release
```

### Running Tests

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage

# Run specific test file
flutter test test/features/onboarding/domain/usecases/complete_onboarding_test.dart
```

## 📱 Features Walkthrough

### 1. Onboarding Flow

The app guides new users through a seamless 3-step onboarding:

1. **Welcome Screen**: Introduction to app value proposition
2. **Goal Selection**: Choose financial goals (debt reduction, savings, etc.)
3. **Category Setup**: Select spending categories to track
4. **User Info**: Enter name and email

**Implementation**: `lib/features/onboarding/presentation/pages/`

### 2. Dashboard

The main hub showing:
- Weekly spending overview
- Monthly spending summary
- Active challenges count
- Recent transactions
- Quick-add transaction button

**Implementation**: `lib/features/dashboard/presentation/pages/dashboard_screen.dart`

### 3. Challenge Hub

Browse and start financial challenges:

- **No-Spend Challenges**: Avoid spending in specific categories
- **Round-Up Savings**: Round up purchases and save the difference
- **Budget Challenges**: Stay under budget in a category
- **Savings Streaks**: Save a minimum amount daily

**Implementation**: `lib/features/challenges/presentation/pages/challenge_hub_screen.dart`

### 4. Transaction Management (Coming Soon)

- Manual transaction entry
- AI-powered categorization
- Sentiment tagging (Guilty Pleasure, Necessary, Investment)
- Search and filtering

### 5. Analytics (Coming Soon)

- Monthly breakdown by category
- Spending trends and patterns
- Comparison to previous periods
- Behavioral insights

## 🎨 Design System

### Color Palette

```dart
Primary: #6366F1 (Indigo)     // Actions, CTAs
Secondary: #10B981 (Emerald)  // Success, savings
Accent: #F59E0B (Amber)       // Warnings, challenges
Error: #EF4444 (Red)          // Overspending
```

### Typography

- **Headings**: Poppins (Bold, SemiBold)
- **Body**: Inter (Regular, Medium)

### Spacing System

Based on 4px increments:
- XS: 4px, SM: 8px, MD: 16px, LG: 24px, XL: 32px

## 🧪 Testing

The project includes comprehensive tests:

### Unit Tests
- Use case validation
- Repository implementations
- Business logic

### BLoC Tests
- Event handling
- State transitions
- Error scenarios

### Example Test

```dart
test('should return User when onboarding is completed successfully', () async {
  // arrange
  when(() => mockRepository.completeOnboarding(...))
      .thenAnswer((_) async => Right(tUser));

  // act
  final result = await usecase(params);

  // assert
  expect(result, Right(tUser));
});
```

## 💰 Monetization Strategy

### Free Tier
- Basic transaction tracking
- 1 active challenge
- Weekly analytics
- Manual transactions

### Premium ($4.99/month)
- **Unlimited** active challenges
- Advanced analytics (emotional spending)
- Personalized AI coaching
- Bank account integration (Plaid)
- Ad-free experience

### In-App Advertising
- Native ads in challenge hub (free tier)
- Banner ads on analytics screens
- Rewarded video for challenge boosts

## 🗺️ Roadmap

See [ROADMAP.md](ROADMAP.md) for detailed development phases.

**Current Status**: Phase 1 - Foundation ✅

### Upcoming Features

- [ ] Transaction CRUD operations
- [ ] Advanced analytics dashboard
- [ ] Push notifications
- [ ] Bank integration (Plaid)
- [ ] Social features (leaderboards, sharing)
- [ ] AI-powered spending insights
- [ ] Dark mode
- [ ] Multi-currency support
- [ ] Export data (CSV, PDF)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Code Style

- Follow [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Use `flutter analyze` to check for issues
- Format code with `dart format .`
- Write tests for new features
- Update documentation

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📞 Contact

**Project Maintainer**: [Your Name]
- Email: your.email@example.com
- GitHub: [@yourusername](https://github.com/yourusername)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Clean Architecture by Robert C. Martin
- BLoC pattern by Felix Angelov
- Material Design 3 by Google

---

**Built with ❤️ using Flutter**

*Mindful Spend - Spend Mindfully, Live Intentionally*
