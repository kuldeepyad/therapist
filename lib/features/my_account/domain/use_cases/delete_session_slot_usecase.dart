
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetDeleteSessionSlotsUsecase implements UseCase<void, DeleteSessionSlotsParams> {
  final AccountRepository repository;

  GetDeleteSessionSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(DeleteSessionSlotsParams params) async {
    return await repository.deleteSessionSlots(params.token, params.therapistId,params.day,params.startTime,params.endTime);
  }
}

class DeleteSessionSlotsParams {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;

  DeleteSessionSlotsParams({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
  });
}