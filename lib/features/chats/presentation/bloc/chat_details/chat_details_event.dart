part of 'chat_details_bloc.dart';

sealed class ChatDetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CheckOrCreateChatEvent extends ChatDetailsEvent {
  final ChatUserEntity user;
  final ChatUserEntity targetUser;
  final String sessionId;

  CheckOrCreateChatEvent(
      {required this.user, required this.targetUser, required this.sessionId});

  @override
  List<Object?> get props => [user, targetUser, sessionId];
}

class UpdateChatSessionEvent extends ChatDetailsEvent {
  final String chatId;
  final String sessionId;
  final int duration;

  UpdateChatSessionEvent({
    required this.chatId,
    required this.sessionId,
    required this.duration,
  });

  @override
  List<Object?> get props => [chatId, duration, sessionId];
}
