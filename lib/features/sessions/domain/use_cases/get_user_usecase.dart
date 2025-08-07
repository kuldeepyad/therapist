import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/user_entity.dart';
import '../repositories/appointmet_repository.dart';


class GetUserUsecase implements UseCase<UserEntity, GetUserParams> {
  final AppointmentRepository repository;

  GetUserUsecase({required this.repository});

  @override
  Future<Either<Failure, UserEntity>> call(GetUserParams params) async {
    return await repository.getUser(params.token, params.userId);
  }
}

class GetUserParams {
  final String token;
  final String userId;

  GetUserParams({
    required this.token,
    required this.userId,
  });
}
