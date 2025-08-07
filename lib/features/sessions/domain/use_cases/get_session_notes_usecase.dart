import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/session_notes_entity.dart';
import '../repositories/appointmet_repository.dart';

class GetSessionNoteUsecase implements UseCase<List<SessionNotesEntity>, GetSessionNotesParams> {
  final AppointmentRepository repository;

  GetSessionNoteUsecase({required this.repository});

  @override
  Future<Either<Failure, List<SessionNotesEntity>>> call(GetSessionNotesParams params) async {
    return await repository.getSessionNotes(params.token, params.clientId,params.therapistId);
  }
}

class GetSessionNotesParams {
  final String token;
  final String clientId;
  final String therapistId;


  GetSessionNotesParams({
    required this.token,
    required this.clientId,
    required this.therapistId,
  });
}

