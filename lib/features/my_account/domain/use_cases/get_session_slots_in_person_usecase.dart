

import 'package:dartz/dartz.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetSessionSlotsInPersonUsecase implements UseCase<List<SessionSlotsEntity>, GetConcernTherapistParams> {
  final AccountRepository repository;

  GetSessionSlotsInPersonUsecase({required this.repository});

  @override
  Future<Either<Failure, List<SessionSlotsEntity>>> call(GetConcernTherapistParams params) async {
    return await repository.getSessionSlotsInPerson(params.token, params.therapistId,params.priceType);
  }
}

class GetConcernTherapistParams {
  final String token;
  final String therapistId;
  final bool priceType;

  GetConcernTherapistParams({
    required this.token,
    required this.therapistId,
    required this.priceType,
  });
}
