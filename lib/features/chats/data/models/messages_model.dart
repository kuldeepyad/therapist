import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/messages_entity.dart';

class MessagesModel extends MessagesEntity {
  MessagesModel({
    required super.messageId,
    required super.url,
    required super.message,
    required super.sentBy,
    required super.status,
    required super.messageType,
    required super.timestamp,
  });

  factory MessagesModel.fromFirestore(DocumentSnapshot doc) {
    return MessagesModel(
      messageId: doc.id,
      url: doc['url'],
      message: doc['message'],
      sentBy: doc['sentBy'],
      status: doc['status'],
      messageType: doc['messageType'],
      timestamp: (doc['timestamp'] as Timestamp).toDate(),
    );
  }

  factory MessagesModel.fromEntity(MessagesEntity entity) {
    return MessagesModel(
      messageId: entity.messageId,
      url: entity.url,
      message: entity.message,
      sentBy: entity.sentBy,
      status: entity.status,
      messageType: entity.messageType,
      timestamp: entity.timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'messageId': messageId,
      'url': url,
      'message': message,
      'sentBy': sentBy,
      'status': status,
      'messageType': messageType,
      'timestamp': timestamp,
    };
  }

  MessagesModel copyWith({
    String? messageId,
    String? url,
    String? message,
    String? sentBy,
    String? status,
    String? messageType,
    DateTime? timestamp,
  }) {
    return MessagesModel(
      messageId: messageId ?? this.messageId,
      url: url ?? this.url,
      message: message ?? this.message,
      sentBy: sentBy ?? this.sentBy,
      status: status ?? this.status,
      messageType: messageType ?? this.messageType,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
