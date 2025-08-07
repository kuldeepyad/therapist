import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/session_slots_entity.dart';
import '../repositories/therapist_repository.dart';

class GetSessionSlotsUsecase
    implements UseCase<SessionSlotsEntity, GetSessionSlotParams> {
  final TherapistRepository repository;

  GetSessionSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, SessionSlotsEntity>> call(GetSessionSlotParams params) async {
    return await repository.getSessionSlots(params.token, params.therapistId,params.date);
  }
}

class GetSessionSlotParams {
  final String token;
  final String therapistId;
  final String date;

  GetSessionSlotParams({
    required this.token,
    required this.therapistId,
    required this.date,
  });
}
