import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/auth_repository.dart';

class MobileSignInUsecase implements UseCase<String, MobileSignInParams> {
  final AuthRepository repository;

  MobileSignInUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(MobileSignInParams params) async {
    return await repository.mobileSignIn(params.mobile,params.countryCode);
  }
}


class MobileSignInParams {
  final String mobile;
  final String countryCode;


  MobileSignInParams({
    required this.mobile,
    required this.countryCode,
  });
}