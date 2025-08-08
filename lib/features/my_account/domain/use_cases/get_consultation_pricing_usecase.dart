
import 'package:dartz/dartz.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/account_repository.dart';

class GetConsultationPricingUsecase implements UseCase<SessionPricingEntity, GetConsultantPricingParams> {
  final AccountRepository repository;

  GetConsultationPricingUsecase({required this.repository});

  @override
  Future<Either<Failure, SessionPricingEntity>> call(GetConsultantPricingParams params) async {
    return await repository.getConsultantPricing(params.token,params.id);
  }
}


class GetConsultantPricingParams {
  final String token;
  final String id;

  GetConsultantPricingParams({
    required this.token,
    required this.id,
  });

}
