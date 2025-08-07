
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetGenerateSessionSlotsInPersonUsecase implements UseCase<void, GenerateSessionSlotsParams1> {
  final AccountRepository repository;

  GetGenerateSessionSlotsInPersonUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(GenerateSessionSlotsParams1 params) async {
    return await repository.generateTherapistInPersonSlots(params.token, params.therapistId,params.day,params.startTime,params.endTime,params.affordable);
  }
}

class GenerateSessionSlotsParams1 {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final bool affordable;

  GenerateSessionSlotsParams1({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.affordable,
  });
}