import 'package:therapist/features/master/domain/entities/expertise_entity.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class GetExpertiseUsecase implements UseCase<List<ExpertiseEntity>, String> {
  final MasterRepository repository;

  GetExpertiseUsecase({required this.repository});

  @override
  Future<Either<Failure, List<ExpertiseEntity>>> call(String token) async {
    return await repository.getExpertise(token);
  }
}
