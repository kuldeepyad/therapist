
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class DeleteInPersonSessionSlotsUsecase implements UseCase<void, DeleteInPersonSessionSlotsParams> {
  final AccountRepository repository;

  DeleteInPersonSessionSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(DeleteInPersonSessionSlotsParams params) async {
    return await repository.deleteInPersonSessionSlots(params.token, params.therapistId,params.day,params.startTime,params.endTime);
  }
}

class DeleteInPersonSessionSlotsParams {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;

  DeleteInPersonSessionSlotsParams({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
  });
}