

import 'package:dartz/dartz.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetSessionSlotsPreConsultationUsecase implements UseCase<List<SessionSlotsEntity>, GetGenerateSessionSlotsPreConsultParams> {
  final AccountRepository repository;

  GetSessionSlotsPreConsultationUsecase({required this.repository});

  @override
  Future<Either<Failure, List<SessionSlotsEntity>>> call(GetGenerateSessionSlotsPreConsultParams params) async {
    return await repository.getSessionSlotsPreConsultation(params.token, params.therapistId,params.priceType);
  }
}

class GetGenerateSessionSlotsPreConsultParams {
  final String token;
  final String therapistId;
  final bool priceType;

  GetGenerateSessionSlotsPreConsultParams({
    required this.token,
    required this.therapistId,
    required this.priceType,
  });
}
