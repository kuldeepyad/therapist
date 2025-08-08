import 'package:dartz/dartz.dart';
import 'package:therapist/features/insights/domain/entities/transaction_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/insights_repository.dart';

class TransactionHistoryUsecase
    implements UseCase<List<TransactionEntity>, TransactionHistoryParams> {
  final InsightsRepository repository;

  TransactionHistoryUsecase({required this.repository});

  @override
  Future<Either<Failure, List<TransactionEntity>>> call(
      TransactionHistoryParams params) async {
    return await repository.getTransactionHistoryForTherapist(
        params.token, params.startDate, params.endDate);
  }
}

class TransactionHistoryParams {
  final String token;
  final String startDate;
  final String endDate;

  TransactionHistoryParams({
    required this.token,
    required this.startDate,
    required this.endDate,
  });
}
