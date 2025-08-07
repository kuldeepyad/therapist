
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/appointment_graph_entity.dart';
import '../repositories/insights_repository.dart';

class GetAppointmentGraphUsecase implements UseCase<AppointmentGraphEntity, String > {
  final InsightsRepository repository;

  GetAppointmentGraphUsecase({required this.repository});

  @override
  Future<Either<Failure, AppointmentGraphEntity>> call(String token) async {
    return await repository.getGraphAppointmentData(token);
  }
}