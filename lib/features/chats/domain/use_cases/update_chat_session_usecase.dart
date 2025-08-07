import 'package:therapist/features/chats/domain/repositories/chats_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';

class UpdateChatSessionUsecase implements UseCase<void, UpdateChatSessionParams> {
  final ChatRepository repository;

  UpdateChatSessionUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(UpdateChatSessionParams params) {
    return repository.updateChatSession(
        params.chatId, params.sessionId, params.duration);
  }
}

class UpdateChatSessionParams {
  final String chatId;
  final String sessionId;
  final int duration;

  UpdateChatSessionParams({
    required this.chatId,
    required this.sessionId,
    required this.duration,
  });
}
