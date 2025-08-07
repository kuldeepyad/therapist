class MessagesEntity {
  final String messageId;
  final String url;
  final String message;
  final String sentBy;
  final String status;
  final String messageType;
  final DateTime timestamp;

  MessagesEntity({
    required this.messageId,
    required this.url,
    required this.message,
    required this.sentBy,
    required this.status,
    required this.messageType,
    required this.timestamp,
  });
}
