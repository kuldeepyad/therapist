
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetGenerateSessionSlotsUsecase implements UseCase<void, GenerateSessionSlotsParams> {
  final AccountRepository repository;

  GetGenerateSessionSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(GenerateSessionSlotsParams params) async {
    return await repository.generateSessionSlots(params.token, params.therapistId,params.day,params.startTime,params.endTime,params.affordable);
  }
}

class GenerateSessionSlotsParams {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final bool affordable;

  GenerateSessionSlotsParams({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.affordable,
  });
}