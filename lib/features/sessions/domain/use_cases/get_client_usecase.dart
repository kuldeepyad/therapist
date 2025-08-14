
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/user_entity.dart';
import '../repositories/appointmet_repository.dart';

class GetClientUseCase implements UseCase<List<UserEntity>, GetClientParams> {
  final AppointmentRepository repository;

  GetClientUseCase({required this.repository});

  @override
  Future<Either<Failure, List<UserEntity>>> call(GetClientParams params) async {
    return await repository.getClientLis(params.token,params.therapistId);
  }
}

class GetClientParams {
  final String token;
  final String therapistId;

  GetClientParams({
    required this.token,
    required this.therapistId,
  });
}