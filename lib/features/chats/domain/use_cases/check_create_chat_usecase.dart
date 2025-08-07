import 'package:therapist/core/common/usecases/usecase.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/chats_entity.dart';
import '../repositories/chats_repository.dart';

class CheckOrCreateChatUsecase
    implements UseCase<ChatsEntity, CheckOrCreateChatParams> {
  final ChatRepository repository;

  CheckOrCreateChatUsecase({required this.repository});

  @override
  Future<Either<Failure, ChatsEntity>> call(CheckOrCreateChatParams params) {
    return repository.checkOrCreateChat(
      params.user,
      params.targetUser,
      params.sessionId,
    );
  }
}

class CheckOrCreateChatParams {
  final ChatUserEntity user;
  final ChatUserEntity targetUser;
  final String sessionId;

  CheckOrCreateChatParams({
    required this.user,
    required this.targetUser,
    required this.sessionId,
  });
}
