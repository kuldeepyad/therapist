import 'package:dartz/dartz.dart';
import 'package:therapist/features/home/domain/entities/earning_enitity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/therapist_repository.dart';

class GetEarningUsecase implements UseCase<EarningEntity, GetEarningParams> {
  final TherapistRepository repository;

  GetEarningUsecase({required this.repository});

  @override
  Future<Either<Failure, EarningEntity>> call(GetEarningParams params) async {
    return await repository.getEarningAndCounts(params.token, params.endDate, params.startDate, params.therapistId);
  }
}

class GetEarningParams {
  final String token;
  final String endDate;
  final String startDate;
  final String therapistId;

  GetEarningParams({
    required this.token,
    required this.endDate,
    required this.startDate,
    required this.therapistId,
  });
}