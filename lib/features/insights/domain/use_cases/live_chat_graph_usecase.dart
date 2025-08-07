import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/live_chat_graph_entity.dart';
import '../repositories/insights_repository.dart';

class GetLiveChatGraphUsecase implements UseCase<LiveChatGraphEntity, String > {
  final InsightsRepository repository;

  GetLiveChatGraphUsecase({required this.repository});

  @override
  Future<Either<Failure, LiveChatGraphEntity>> call(String token) async {
    return await repository.getGraphLiveData(token);
  }
}