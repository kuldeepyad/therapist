
class ChatsEntity {
  final String chatId;
  final String lastMessage;
  final String lastMessageType;
  final String chatStatus;
  final List<ChatSessionEntity> sessions;
  final DateTime lastMessageTimestamp;
  final List<ChatUserEntity> participants;


  ChatsEntity({
    required this.chatId,
    required this.lastMessage,
    required this.chatStatus,
    required this.sessions,
    required this.lastMessageType,
    required this.lastMessageTimestamp,
    required this.participants,
  });
}

class ChatUserEntity {
  final String userId;
  final String name;
  final int unreadCount;
  final String profilePicture;
  final DateTime lastOnline;

  ChatUserEntity({
    required this.userId,
    required this.name,
    required this.unreadCount,
    required this.profilePicture,
    required this.lastOnline,
  });
}


class ChatSessionEntity {
  final String sessionId;
  final int? duration;
  final DateTime startDateTime;
  final DateTime? endDateTime;

  ChatSessionEntity({
    required this.sessionId,
    required this.duration,
    required this.startDateTime,
    required this.endDateTime
  });
}
