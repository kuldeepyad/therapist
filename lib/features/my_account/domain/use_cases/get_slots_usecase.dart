import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/all_slots_entity.dart';
import '../repositories/account_repository.dart';

class GetSlotsUsecase implements UseCase<AllSlotsEntity, GetSlotsParams> {
  final AccountRepository repository;

  GetSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, AllSlotsEntity>> call(
      GetSlotsParams params) async {
    return await repository.getSlots(params);
  }
}

class GetSlotsParams {
  final String token;
  final String therapistId;
  final String sessionType;
  final String appointmentType;

  GetSlotsParams({
    required this.token,
    required this.therapistId,
    required this.sessionType,
    required this.appointmentType,
  });
}
