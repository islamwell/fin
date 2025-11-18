import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/dashboard_repository.dart';

/// Use case for getting dashboard data
class GetDashboardData
    implements UseCase<DashboardData, GetDashboardDataParams> {
  final DashboardRepository repository;

  GetDashboardData(this.repository);

  @override
  Future<Either<Failure, DashboardData>> call(
      GetDashboardDataParams params) async {
    if (params.userId.isEmpty) {
      return const Left(ValidationFailure('User ID cannot be empty'));
    }

    return await repository.getDashboardData(params.userId);
  }
}

class GetDashboardDataParams extends Equatable {
  final String userId;

  const GetDashboardDataParams({required this.userId});

  @override
  List<Object?> get props => [userId];
}
