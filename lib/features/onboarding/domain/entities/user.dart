import 'package:equatable/equatable.dart';

/// User entity representing a Mindful Spend user
class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final List<String> financialGoals;
  final List<String> selectedCategories;
  final bool isPremium;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.financialGoals,
    required this.selectedCategories,
    this.isPremium = false,
    required this.createdAt,
    this.updatedAt,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    List<String>? financialGoals,
    List<String>? selectedCategories,
    bool? isPremium,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      financialGoals: financialGoals ?? this.financialGoals,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      isPremium: isPremium ?? this.isPremium,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        financialGoals,
        selectedCategories,
        isPremium,
        createdAt,
        updatedAt,
      ];
}
