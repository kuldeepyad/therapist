import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class DeletePreConsultationSessionSlotsUsecase implements UseCase<void, DeletePreConsultationSlotsParams> {
  final AccountRepository repository;

  DeletePreConsultationSessionSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(DeletePreConsultationSlotsParams params) async {
    return await repository.deletePreConsultationSessionSlots(params.token, params.therapistId,params.day,params.startTime,params.endTime);
  }
}

class DeletePreConsultationSlotsParams {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;

  DeletePreConsultationSlotsParams({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
  });
}