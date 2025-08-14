
import 'package:dartz/dartz.dart';
import 'package:therapist/features/sessions/domain/entities/appointment_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/appointmet_repository.dart';

class GetAppointmentDetailsUsecase
    implements UseCase<AppointmentEntity, AppointmentDetailsParams> {
  final AppointmentRepository repository;

  GetAppointmentDetailsUsecase({required this.repository});

  @override
  Future<Either<Failure, AppointmentEntity>> call(AppointmentDetailsParams params) async {
    return await repository.getAppointmentDetail(
        params.token, params.appointmentId);
  }
}

class AppointmentDetailsParams {
  final String token;
  final String appointmentId;

  AppointmentDetailsParams({
    required this.token,
    required this.appointmentId,
  });
}
