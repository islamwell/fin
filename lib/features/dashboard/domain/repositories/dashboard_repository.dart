import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/transaction.dart';

/// Dashboard data aggregation
class DashboardData {
  final double weeklyTotal;
  final double monthlyTotal;
  final List<Transaction> recentTransactions;
  final Map<String, double> categoryBreakdown;
  final int activeChallengesCount;

  DashboardData({
    required this.weeklyTotal,
    required this.monthlyTotal,
    required this.recentTransactions,
    required this.categoryBreakdown,
    required this.activeChallengesCount,
  });
}

/// Repository interface for dashboard operations
abstract class DashboardRepository {
  /// Get dashboard data
  Future<Either<Failure, DashboardData>> getDashboardData(String userId);

  /// Get transactions for a date range
  Future<Either<Failure, List<Transaction>>> getTransactions({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  });

  /// Add a transaction
  Future<Either<Failure, Transaction>> addTransaction(Transaction transaction);

  /// Update a transaction
  Future<Either<Failure, Transaction>> updateTransaction(
      Transaction transaction);

  /// Delete a transaction
  Future<Either<Failure, void>> deleteTransaction(String transactionId);
}
