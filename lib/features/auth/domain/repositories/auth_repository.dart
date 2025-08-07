import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/therapist_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> refreshToken(String refreshToken);

  Future<Either<Failure, String>> mobileSignIn(
      String mobile, String countryCode);

  Future<Either<Failure, String>> emailSignIn(String email);

  Future<Either<Failure, void>> sendMobileOTP(
      String mobile, String countryCode);

  Future<Either<Failure, void>> sendEmailOTP(String email);

  Future<Either<Failure, TherapistEntity>> verifyMobileOTP(
      String mobile, String otp);

  Future<Either<Failure, TherapistEntity>> verifyEmailOTP(String email, String otp);
}
