
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetGenerateSessionSlotsPreConsultationUsecase implements UseCase<void, GenerateSessionSlotsParams2> {
  final AccountRepository repository;

  GetGenerateSessionSlotsPreConsultationUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(GenerateSessionSlotsParams2 params) async {
    return await repository.generateTherapistPreconsultationSlots(params.token, params.therapistId,params.day,params.startTime,params.endTime,params.affordable);
  }
}

class GenerateSessionSlotsParams2 {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final bool affordable;

  GenerateSessionSlotsParams2({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.affordable,
  });
}