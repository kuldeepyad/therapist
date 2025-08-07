import 'package:therapist/features/master/domain/entities/user_type_entity.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class GetUserTypeUsecase implements UseCase<List<UserTypeEntity>, String> {
  final MasterRepository repository;

  GetUserTypeUsecase({required this.repository});

  @override
  Future<Either<Failure, List<UserTypeEntity>>> call(String token) async {
    return await repository.getUserTypes(token);
  }
}
