import 'package:dartz/dartz.dart';



import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/auth_repository.dart';

class RefreshTokenUsecase implements UseCase<String, String> {
  final AuthRepository repository;

  RefreshTokenUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(String refreshToken) async {
    return await repository.refreshToken(refreshToken);
  }
}
