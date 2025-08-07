import 'package:dartz/dartz.dart';
import 'package:therapist/features/sessions/domain/entities/client_history_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/appointmet_repository.dart';

class GetClientHistoryUsecase implements UseCase<ClientHistoryEntity, ClientHistoryParams> {
  final AppointmentRepository repository;

  GetClientHistoryUsecase({required this.repository});

  @override
  Future<Either<Failure, ClientHistoryEntity>> call(ClientHistoryParams params) async {
    return await repository.getClientHistory(
        params.token, params.clientId);
  }
}

class ClientHistoryParams {
  final String token;
  final String clientId;

  ClientHistoryParams({
    required this.token,
    required this.clientId,
  });
}
