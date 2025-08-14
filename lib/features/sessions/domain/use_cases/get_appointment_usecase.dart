import 'package:dartz/dartz.dart';
import 'package:therapist/features/sessions/domain/entities/appointment_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/appointmet_repository.dart';

class GetUpcomingAppointmentUsecase
    implements UseCase<List<AppointmentEntity>, GetAppointmentParams> {
  final AppointmentRepository repository;

  GetUpcomingAppointmentUsecase({required this.repository});

  @override
  Future<Either<Failure, List<AppointmentEntity>>> call(
      GetAppointmentParams params) async {
    return await repository.getUpcomingAppointments(
        params.token, params.therapistId);
  }
}

class GetCompletedAppointmentUsecase
    implements UseCase<List<AppointmentEntity>, GetAppointmentParams> {
  final AppointmentRepository repository;

  GetCompletedAppointmentUsecase({required this.repository});

  @override
  Future<Either<Failure, List<AppointmentEntity>>> call(
      GetAppointmentParams params) async {
    return await repository.getCompletedAppointments(
        params.token, params.therapistId);
  }
}

class GetCancelledAppointmentUsecase
    implements UseCase<List<AppointmentEntity>, GetAppointmentParams> {
  final AppointmentRepository repository;

  GetCancelledAppointmentUsecase({required this.repository});

  @override
  Future<Either<Failure, List<AppointmentEntity>>> call(
      GetAppointmentParams params) async {
    return await repository.getCancelledAppointments(
        params.token, params.therapistId);
  }
}

class GetAppointmentParams {
  final String token;
  final String therapistId;

  GetAppointmentParams({
    required this.token,
    required this.therapistId,
  });
}
