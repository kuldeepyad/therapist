
import 'package:dartz/dartz.dart';
import 'package:therapist/features/sessions/domain/entities/refer_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/appointmet_repository.dart';

class GetReferUseCase implements UseCase<List<ReferEntity>, String> {
  final AppointmentRepository repository;

  GetReferUseCase({required this.repository});

  @override
  Future<Either<Failure, List<ReferEntity>>> call(String token) async {
    return await repository.getReferLis(token);
  }
}