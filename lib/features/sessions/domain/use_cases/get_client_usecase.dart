
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/client_entity.dart';
import '../repositories/appointmet_repository.dart';

class GetClientUseCase implements UseCase<List<ClientEntity>, String> {
  final AppointmentRepository repository;

  GetClientUseCase({required this.repository});

  @override
  Future<Either<Failure, List<ClientEntity>>> call(String token) async {
    return await repository.getClientLis(token);
  }
}