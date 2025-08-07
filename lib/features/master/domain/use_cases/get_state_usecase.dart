import 'package:therapist/features/master/domain/entities/state_entity.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class GetStateUsecase implements UseCase<List<StateEntity>, String> {
  final MasterRepository repository;

  GetStateUsecase({required this.repository});

  @override
  Future<Either<Failure, List<StateEntity>>> call(String token) async {
    return await repository.getStates(token);
  }
}
