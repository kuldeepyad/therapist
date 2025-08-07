import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/chats_entity.dart';

abstract class ChatRepository {
  Future<Either<Failure,String>> startChatSession(
      String token, String clientId, String therapistId);

  Future<Either<Failure,void>> endChatSession(String token, String liveChatId, int duration,
      int price, String endedBy, String reason, String reasonDesc);

  Future<Either<Failure, ChatsEntity>> checkOrCreateChat(
      ChatUserEntity user, ChatUserEntity targetUser, String sessionId);

  Stream<Either<Failure, List<ChatsEntity>>> getChatsForUser(String userId);

  Future<Either<Failure,void>> updateChatSession(String chatId, String sessionId,int duration);

  Future<Either<Failure, bool>> toggleLiveStatus(String token, String therapistId, bool liveStatus);


}
