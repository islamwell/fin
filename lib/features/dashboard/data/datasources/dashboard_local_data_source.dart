import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/errors/exceptions.dart';
import '../models/transaction_model.dart';

/// Abstract class for dashboard local data source
abstract class DashboardLocalDataSource {
  /// Get all transactions for a user
  Future<List<TransactionModel>> getTransactions(String userId);

  /// Save transaction
  Future<TransactionModel> saveTransaction(TransactionModel transaction);

  /// Update transaction
  Future<TransactionModel> updateTransaction(TransactionModel transaction);

  /// Delete transaction
  Future<void> deleteTransaction(String transactionId);

  /// Get transactions for date range
  Future<List<TransactionModel>> getTransactionsByDateRange({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  });
}

/// Implementation of dashboard local data source
class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String transactionsKey = 'transactions';

  DashboardLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<TransactionModel>> getTransactions(String userId) async {
    try {
      final jsonString = sharedPreferences.getString(transactionsKey);
      if (jsonString == null) return [];

      final List<dynamic> jsonList = json.decode(jsonString);
      final allTransactions = jsonList
          .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
          .toList();

      // Filter by userId
      return allTransactions
          .where((transaction) => transaction.userId == userId)
          .toList();
    } catch (e) {
      throw CacheException('Failed to get transactions: ${e.toString()}');
    }
  }

  @override
  Future<TransactionModel> saveTransaction(
      TransactionModel transaction) async {
    try {
      final transactions = await getTransactions(transaction.userId);
      transactions.add(transaction);

      final jsonList = transactions.map((t) => t.toJson()).toList();
      await sharedPreferences.setString(
          transactionsKey, json.encode(jsonList));

      return transaction;
    } catch (e) {
      throw CacheException('Failed to save transaction: ${e.toString()}');
    }
  }

  @override
  Future<TransactionModel> updateTransaction(
      TransactionModel transaction) async {
    try {
      final transactions = await getTransactions(transaction.userId);
      final index =
          transactions.indexWhere((t) => t.id == transaction.id);

      if (index == -1) {
        throw CacheException('Transaction not found');
      }

      transactions[index] = transaction;

      final jsonList = transactions.map((t) => t.toJson()).toList();
      await sharedPreferences.setString(
          transactionsKey, json.encode(jsonList));

      return transaction;
    } catch (e) {
      throw CacheException('Failed to update transaction: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteTransaction(String transactionId) async {
    try {
      // Get all transactions (from all users)
      final jsonString = sharedPreferences.getString(transactionsKey);
      if (jsonString == null) return;

      final List<dynamic> jsonList = json.decode(jsonString);
      final allTransactions = jsonList
          .map((json) => TransactionModel.fromJson(json as Map<String, dynamic>))
          .toList();

      // Remove the transaction
      allTransactions.removeWhere((t) => t.id == transactionId);

      final jsonListUpdated = allTransactions.map((t) => t.toJson()).toList();
      await sharedPreferences.setString(
          transactionsKey, json.encode(jsonListUpdated));
    } catch (e) {
      throw CacheException('Failed to delete transaction: ${e.toString()}');
    }
  }

  @override
  Future<List<TransactionModel>> getTransactionsByDateRange({
    required String userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final transactions = await getTransactions(userId);
      return transactions
          .where((t) =>
              t.transactionDate.isAfter(startDate) &&
              t.transactionDate.isBefore(endDate))
          .toList();
    } catch (e) {
      throw CacheException(
          'Failed to get transactions by date range: ${e.toString()}');
    }
  }
}
