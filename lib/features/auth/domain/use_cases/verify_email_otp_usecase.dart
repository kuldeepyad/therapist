import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/therapist_entity.dart';
import '../repositories/auth_repository.dart';

class VerifyEmailOtpUsecase
    implements UseCase<TherapistEntity, VerifyEmailOtpParams> {
  final AuthRepository repository;

  VerifyEmailOtpUsecase({required this.repository});

  @override
  Future<Either<Failure, TherapistEntity>> call(VerifyEmailOtpParams params) async {
    return await repository.verifyEmailOTP(params.email, params.otp);
  }
}

class VerifyEmailOtpParams {
  final String email;
  final String otp;

  VerifyEmailOtpParams({
    required this.email,
    required this.otp,
  });
}
