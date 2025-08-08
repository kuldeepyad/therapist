
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class CreateSlotsUsecase implements UseCase<void, CreateSlotsParams> {
  final AccountRepository repository;

  CreateSlotsUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(CreateSlotsParams params) async {
    return await repository.createSlots(params);
  }
}

class CreateSlotsParams {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final String sessionType;
  final String appointmentType;

  CreateSlotsParams({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.sessionType,
    required this.appointmentType,
  });
}