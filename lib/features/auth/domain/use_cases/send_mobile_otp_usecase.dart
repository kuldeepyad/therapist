import 'package:dartz/dartz.dart';



import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/auth_repository.dart';

class SendMobileOtpUsecase implements UseCase<void, SendMobileOtpParams> {
  final AuthRepository repository;

  SendMobileOtpUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(SendMobileOtpParams params) async {
    return await repository.sendMobileOTP(params.mobile,params.countryCode);
  }
}

class SendMobileOtpParams {
  final String mobile;
  final String countryCode;


  SendMobileOtpParams({
    required this.mobile,
    required this.countryCode,
  });
}
