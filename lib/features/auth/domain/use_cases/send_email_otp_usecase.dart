import 'package:dartz/dartz.dart';



import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/auth_repository.dart';

class SendEmailOtpUsecase implements UseCase<void, String> {
  final AuthRepository repository;

  SendEmailOtpUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(String email) async {
    return await repository.sendEmailOTP(email);
  }
}
