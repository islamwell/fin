import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/transaction.dart';

part 'transaction_model.g.dart';

@JsonSerializable()
class TransactionModel extends Transaction {
  const TransactionModel({
    required super.id,
    required super.userId,
    required super.amount,
    required super.category,
    super.subcategory,
    super.merchantName,
    super.sentiment,
    super.notes,
    super.tags,
    required super.transactionDate,
    required super.createdAt,
    super.updatedAt,
    super.isManual,
    super.externalId,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);

  factory TransactionModel.fromEntity(Transaction transaction) {
    return TransactionModel(
      id: transaction.id,
      userId: transaction.userId,
      amount: transaction.amount,
      category: transaction.category,
      subcategory: transaction.subcategory,
      merchantName: transaction.merchantName,
      sentiment: transaction.sentiment,
      notes: transaction.notes,
      tags: transaction.tags,
      transactionDate: transaction.transactionDate,
      createdAt: transaction.createdAt,
      updatedAt: transaction.updatedAt,
      isManual: transaction.isManual,
      externalId: transaction.externalId,
    );
  }

  Transaction toEntity() {
    return Transaction(
      id: id,
      userId: userId,
      amount: amount,
      category: category,
      subcategory: subcategory,
      merchantName: merchantName,
      sentiment: sentiment,
      notes: notes,
      tags: tags,
      transactionDate: transactionDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isManual: isManual,
      externalId: externalId,
    );
  }
}
