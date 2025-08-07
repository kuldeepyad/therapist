import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/all_user_entity.dart';
import '../repositories/therapist_repository.dart';

class GetAllUserUsecase
    implements UseCase<List<AllUserEntity>, String> {
  final TherapistRepository repository;

  GetAllUserUsecase({required this.repository});

  @override
  Future<Either<Failure, List<AllUserEntity>>> call(String token) async {
    return await repository.getAllUsers(token);
  }
}
