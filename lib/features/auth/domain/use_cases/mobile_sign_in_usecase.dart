import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/auth_repository.dart';

class MobileSignInUsecase implements UseCase<String, String> {
  final AuthRepository repository;

  MobileSignInUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(String mobile) async {
    return await repository.mobileSignIn(mobile);
  }
}


