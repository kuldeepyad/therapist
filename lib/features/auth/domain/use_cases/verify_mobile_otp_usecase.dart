import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/therapist_entity.dart';
import '../repositories/auth_repository.dart';

class VerifyMobileOtpUsecase
    implements UseCase<TherapistEntity, VerifyMobileOtpParams> {
  final AuthRepository repository;

  VerifyMobileOtpUsecase({required this.repository});

  @override
  Future<Either<Failure, TherapistEntity>> call(
      VerifyMobileOtpParams params) async {
    return await repository.verifyMobileOTP(params.mobile, params.otp);
  }
}

class VerifyMobileOtpParams {
  final String mobile;
  final String otp;

  VerifyMobileOtpParams({
    required this.mobile,
    required this.otp,
  });
}
