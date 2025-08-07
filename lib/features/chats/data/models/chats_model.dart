import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/chats_entity.dart';

class ChatsModel extends ChatsEntity {
  ChatsModel({
    required super.chatId,
    required super.lastMessage,
    required super.lastMessageType,
    required super.chatStatus,
    required super.sessions,
    required super.lastMessageTimestamp,
    required super.participants,
  });

  factory ChatsModel.fromFirestore(DocumentSnapshot doc) {
    var participants = (doc['participants'] as List)
        .map((cat) => ChatUserModel.fromJson(cat))
        .toList();

    var sessions = (doc['sessions'] as List)
        .map((session) => ChatSessionModel.fromJson(session))
        .toList();

    return ChatsModel(
      chatId: doc.id,
      lastMessage: doc['lastMessage'],
      lastMessageType: doc['lastMessageType'],
      lastMessageTimestamp: (doc['lastMessageTimestamp'] as Timestamp).toDate(),
      chatStatus: doc['chatStatus'],
      sessions: sessions,
      participants: participants,
    );
  }

  factory ChatsModel.fromEntity(ChatsEntity entity) {
    return ChatsModel(
      chatId: entity.chatId,
      lastMessage: entity.lastMessage,
      lastMessageType: entity.lastMessageType,
      chatStatus: entity.chatStatus,
      sessions:
      entity.sessions.map((s) => ChatSessionModel.fromEntity(s)).toList(),
      lastMessageTimestamp: entity.lastMessageTimestamp,
      participants:
      entity.participants.map((p) => ChatUserModel.fromEntity(p)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chatId': chatId,
      'lastMessage': lastMessage,
      'lastMessageType': lastMessageType,
      'chatStatus': chatStatus,
      'sessions':
      sessions.map((s) => (s as ChatSessionModel).toJson()).toList(),
      'lastMessageTimestamp': lastMessageTimestamp,
      'participants':
      participants.map((p) => (p as ChatUserModel).toJson()).toList(),
    };
  }

  ChatsModel copyWith({
    String? chatId,
    String? lastMessage,
    String? lastMessageType,
    String? chatStatus,
    List<ChatSessionModel>? sessions,
    DateTime? lastMessageTimestamp,
    List<ChatUserModel>? participants,
  }) {
    return ChatsModel(
      chatId: chatId ?? this.chatId,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageType: lastMessageType ?? this.lastMessageType,
      chatStatus: chatStatus ?? this.chatStatus,
      sessions: sessions ?? this.sessions,
      lastMessageTimestamp: lastMessageTimestamp ?? this.lastMessageTimestamp,
      participants: participants ?? this.participants,
    );
  }
}

class ChatUserModel extends ChatUserEntity {
  ChatUserModel({
    required super.userId,
    required super.name,
    required super.unreadCount,
    required super.profilePicture,
    required super.lastOnline,
  });

  factory ChatUserModel.fromJson(Map<String, dynamic> json) {
    return ChatUserModel(
      userId: json['userId'],
      name: json['name'],
      unreadCount: json['unreadCount'],
      profilePicture: json['profilePicture'],
      lastOnline: (json['lastOnline'] as Timestamp).toDate(),
    );
  }

  factory ChatUserModel.fromEntity(ChatUserEntity entity) {
    return ChatUserModel(
      userId: entity.userId,
      name: entity.name,
      unreadCount: entity.unreadCount,
      profilePicture: entity.profilePicture,
      lastOnline: entity.lastOnline,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'unreadCount': unreadCount,
      'profilePicture': profilePicture,
      'lastOnline': lastOnline,
    };
  }

  ChatUserModel copyWith({
    String? userId,
    String? name,
    int? unreadCount,
    String? profilePicture,
    DateTime? lastOnline,
  }) {
    return ChatUserModel(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      unreadCount: unreadCount ?? this.unreadCount,
      profilePicture: profilePicture ?? this.profilePicture,
      lastOnline: lastOnline ?? this.lastOnline,
    );
  }
}

class ChatSessionModel extends ChatSessionEntity {
  ChatSessionModel({
    required super.sessionId,
    required super.duration,
    required super.startDateTime,
    required super.endDateTime,
  });

  factory ChatSessionModel.fromJson(Map<String, dynamic> json) {
    return ChatSessionModel(
      sessionId: json['sessionId'],
      duration: json['duration'],
      startDateTime: (json['startDateTime'] as Timestamp).toDate(),
      endDateTime: json['endDateTime'] != null
          ? (json['endDateTime'] as Timestamp).toDate()
          : null,
    );
  }

  factory ChatSessionModel.fromEntity(ChatSessionEntity entity) {
    return ChatSessionModel(
      sessionId: entity.sessionId,
      duration: entity.duration,
      startDateTime: entity.startDateTime,
      endDateTime: entity.endDateTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sessionId': sessionId,
      'duration': duration,
      'startDateTime': startDateTime,
      'endDateTime': endDateTime,
    };
  }

  ChatSessionModel copyWith({
    String? sessionId,
    int? duration,
    DateTime? startDateTime,
    DateTime? endDateTime,
  }) {
    return ChatSessionModel(
      sessionId: sessionId ?? this.sessionId,
      duration: duration ?? this.duration,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
    );
  }
}
