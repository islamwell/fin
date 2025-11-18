import 'package:dartz/dartz.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_local_data_source.dart';
import '../models/transaction_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardLocalDataSource localDataSource;

  DashboardRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, DashboardData>> getDashboardData(
      String userId) async {
    try {
      final now = DateTime.now();
      final weekStart = now.subtract(const Duration(days: 7));
      final monthStart = DateTime(now.year, now.month, 1);

      final allTransactions = await localDataSource.getTransactions(userId);

      // Calculate weekly total
      final weeklyTransactions = allTransactions
          .where((t) => t.transactionDate.isAfter(weekStart))
          .toList();
      final weeklyTotal = weeklyTransactions.fold<double>(
          0, (sum, t) => sum + t.amount);

      // Calculate monthly total
      final monthlyTransactions = allTransactions
          .where((t) => t.transactionDate.isAfter(monthStart))
          .toList();
      final monthlyTotal = monthlyTransactions.fold<double>(
          0, (sum, t) => sum + t.amount);

      // Get recent transactions
      final recentTransactions = allTransactions
        ..sort((a, b) => b.transactionDate.compareTo(a.transactionDate));
      final top10 = recentTransactions.take(10).toList();

      // Calculate category breakdown
      final Map<String, double> categoryBreakdown = {};
      for (var transaction in monthlyTransactions) {
        categoryBreakdown[transaction.category] =
            (categoryBreakdown[transaction.category] ?? 0) + transaction.amount;
      }

      final dashboardData = DashboardData(
        weeklyTotal: weeklyTotal,
        monthlyTotal: monthlyTotal,
        recentTransactions: top10.map((m) => m.toEntity()).toList(),
        categoryBreakdown: categoryBreakdown,
        activeChallengesCount: 0, // TODO: Get from challenges repository
      );

      return Right(dashboardData);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions({
    required String userId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      List<TransactionModel> transactions;

      if (startDate != null && endDate != null) {
        transactions = await localDataSource.getTransactionsByDateRange(
          userId: userId,
          startDate: startDate,
          endDate: endDate,
        );
      } else {
        transactions = await localDataSource.getTransactions(userId);
      }

      return Right(transactions.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Transaction>> addTransaction(
      Transaction transaction) async {
    try {
      final model = TransactionModel.fromEntity(transaction);
      final saved = await localDataSource.saveTransaction(model);
      return Right(saved.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Transaction>> updateTransaction(
      Transaction transaction) async {
    try {
      final model = TransactionModel.fromEntity(transaction);
      final updated = await localDataSource.updateTransaction(model);
      return Right(updated.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTransaction(String transactionId) async {
    try {
      await localDataSource.deleteTransaction(transactionId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
