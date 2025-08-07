import 'package:dartz/dartz.dart';



import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/auth_repository.dart';

class EmailSignInUsecase implements UseCase<String, String> {
  final AuthRepository repository;

  EmailSignInUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(String email) async {
    return await repository.emailSignIn(email);
  }
}
