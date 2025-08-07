
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/session_slots_entity.dart';
import '../repositories/therapist_repository.dart';

class GetPreconsultationSlotsUsecase
    implements UseCase<SessionSlotsEntity, GetPreconsultationSlotParams> {
  final TherapistRepository repository;

  GetPreconsultationSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, SessionSlotsEntity>> call(
      GetPreconsultationSlotParams params) async {
    return await repository.getPreconsultationSlots(params.token, params.date);
  }
}

class GetPreconsultationSlotParams {
  final String token;
  final String date;

  GetPreconsultationSlotParams({
    required this.token,
    required this.date,
  });
}
