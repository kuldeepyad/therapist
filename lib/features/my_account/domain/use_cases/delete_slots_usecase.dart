
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class DeleteSlotsUsecase implements UseCase<void, DeleteSlotsParams> {
  final AccountRepository repository;

  DeleteSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(DeleteSlotsParams params) async {
    return await repository.deleteSlots(params);
  }
}

class DeleteSlotsParams {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final String sessionType;
  final String appointmentType;

  DeleteSlotsParams({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.sessionType,
    required this.appointmentType,
  });
}