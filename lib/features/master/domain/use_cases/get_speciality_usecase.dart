import 'package:therapist/features/master/domain/entities/speciality_entity.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class GetSpecialityUsecase implements UseCase<List<SpecialityEntity>, String> {
  final MasterRepository repository;

  GetSpecialityUsecase({required this.repository});

  @override
  Future<Either<Failure, List<SpecialityEntity>>> call(String token) async {
    return await repository.getSpeciality(token);
  }
}
