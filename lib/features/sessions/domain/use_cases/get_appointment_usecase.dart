
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/appointment_entity.dart';
import '../repositories/appointmet_repository.dart';

class GetAppointmentsUsecase implements UseCase<List<AppointmentEntity>, GetAppointmentsParams> {
  final AppointmentRepository repository;

  GetAppointmentsUsecase({required this.repository});

  @override
  Future<Either<Failure, List<AppointmentEntity>>> call(
      GetAppointmentsParams params) async {
    return await repository.getAllAppointments(
        params.token, params.therapistid, params.status);
  }
}

class GetAppointmentsParams {
  final String token;
  final String therapistid;
  final int status;

  GetAppointmentsParams({
    required this.token,
    required this.therapistid,
    required this.status,
  });
}
