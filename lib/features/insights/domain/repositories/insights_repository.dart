import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/appointment_graph_entity.dart';
import '../entities/live_chat_graph_entity.dart';

abstract class InsightsRepository {

  Future<Either<Failure, AppointmentGraphEntity>> getGraphAppointmentData(String token);
  Future<Either<Failure, LiveChatGraphEntity>> getGraphLiveData(String token);

}
