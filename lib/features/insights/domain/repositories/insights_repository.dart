import 'package:dartz/dartz.dart';
import 'package:therapist/features/insights/domain/entities/transaction_entity.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/appointment_graph_entity.dart';
import '../entities/live_chat_graph_entity.dart';

abstract class InsightsRepository {
  Future<Either<Failure, AppointmentGraphEntity>> getGraphAppointmentData(
      String token);

  Future<Either<Failure, LiveChatGraphEntity>> getGraphLiveData(String token);

  Future<Either<Failure, List<TransactionEntity>>>
      getTransactionHistoryForTherapist(
          String token, String startDate, String endDate);
}
