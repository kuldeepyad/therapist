part of 'chat_session_bloc.dart';

sealed class ChatSessionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class StartChatSessionEvent extends ChatSessionEvent {
  final String token;
  final String clientId;
  final String therapistId;

  StartChatSessionEvent({
    required this.token,
    required this.clientId,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token, clientId, therapistId];
}

class EndChatSessionEvent extends ChatSessionEvent {
  final String token;
  final String liveChatId;
  final int duration;
  final int price;
  final String endedBy;
  final String reason;
  final String reasonDesc;

  EndChatSessionEvent({
    required this.token,
    required this.liveChatId,
    required this.duration,
    required this.price,
    required this.endedBy,
    required this.reason,
    required this.reasonDesc,
  });

  @override
  List<Object?> get props =>
      [token, liveChatId, duration, price, endedBy, reason, reasonDesc];
}
