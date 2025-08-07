import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/session_notes_entity.dart';
import '../repositories/appointmet_repository.dart';

class GetSessionNotesAppointmentUsecase implements UseCase<List<SessionNotesEntity>, GetSessionNotesAppointmentParams> {
  final AppointmentRepository repository;

  GetSessionNotesAppointmentUsecase({required this.repository});

  @override
  Future<Either<Failure, List<SessionNotesEntity>>> call(GetSessionNotesAppointmentParams params) async {
    return await repository.getSessionNotesByAppointment(params.token, params.appointmentId);
  }
}

class GetSessionNotesAppointmentParams {
  final String token;
  final String appointmentId;


  GetSessionNotesAppointmentParams({
    required this.token,
    required this.appointmentId,
  });
}

