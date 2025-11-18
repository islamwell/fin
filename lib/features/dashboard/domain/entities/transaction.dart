import 'package:equatable/equatable.dart';

/// Transaction entity representing a financial transaction
class Transaction extends Equatable {
  final String id;
  final String userId;
  final double amount;
  final String category;
  final String? subcategory;
  final String? merchantName;
  final String? sentiment; // 'Guilty Pleasure', 'Necessary', 'Investment', etc.
  final String? notes;
  final List<String> tags;
  final DateTime transactionDate;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isManual; // True if user added manually, false if auto-imported
  final String? externalId; // For bank-imported transactions

  const Transaction({
    required this.id,
    required this.userId,
    required this.amount,
    required this.category,
    this.subcategory,
    this.merchantName,
    this.sentiment,
    this.notes,
    this.tags = const [],
    required this.transactionDate,
    required this.createdAt,
    this.updatedAt,
    this.isManual = true,
    this.externalId,
  });

  Transaction copyWith({
    String? id,
    String? userId,
    double? amount,
    String? category,
    String? subcategory,
    String? merchantName,
    String? sentiment,
    String? notes,
    List<String>? tags,
    DateTime? transactionDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isManual,
    String? externalId,
  }) {
    return Transaction(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
      merchantName: merchantName ?? this.merchantName,
      sentiment: sentiment ?? this.sentiment,
      notes: notes ?? this.notes,
      tags: tags ?? this.tags,
      transactionDate: transactionDate ?? this.transactionDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isManual: isManual ?? this.isManual,
      externalId: externalId ?? this.externalId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        amount,
        category,
        subcategory,
        merchantName,
        sentiment,
        notes,
        tags,
        transactionDate,
        createdAt,
        updatedAt,
        isManual,
        externalId,
      ];
}
