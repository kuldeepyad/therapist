import 'package:therapist/features/master/domain/entities/concern_entity.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class GetConcernUsecase
    implements UseCase<List<ConcernEntity>, GetConcernParams> {
  final MasterRepository repository;

  GetConcernUsecase({required this.repository});

  @override
  Future<Either<Failure, List<ConcernEntity>>> call(
      GetConcernParams params) async {
    return await repository.getConcerns(params.userType, params.token);
  }
}

class GetConcernParams {
  final String userType;
  final String token;

  GetConcernParams({
    required this.userType,
    required this.token,
  });
}
