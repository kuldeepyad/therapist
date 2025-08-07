
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/appointment_detail_entity.dart';
import '../repositories/appointmet_repository.dart';

class GetAppointmentDetailsUsecase
    implements UseCase<AppointmentDetailsEntity, AppointmentDetailsParams> {
  final AppointmentRepository repository;

  GetAppointmentDetailsUsecase({required this.repository});

  @override
  Future<Either<Failure, AppointmentDetailsEntity>> call(AppointmentDetailsParams params) async {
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
