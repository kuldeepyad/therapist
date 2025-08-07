import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../../../auth/domain/entities/therapist_entity.dart';
import '../repositories/account_repository.dart';

class GetTherapistUsecase implements UseCase<TherapistEntity, GetTherapistParams> {
  final AccountRepository repository;

  GetTherapistUsecase({required this.repository});

  @override
  Future<Either<Failure, TherapistEntity>> call(GetTherapistParams params) async {
    return await repository.getTherapist(params.token, params.userId);
  }
}

class GetTherapistParams {
  final String token;
  final String userId;

  GetTherapistParams({
    required this.token,
    required this.userId,
  });
}
