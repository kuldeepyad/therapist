part of 'send_message_bloc.dart';

sealed class SendMessageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SendTextMessageEvent extends SendMessageEvent {
  final String chatId;
  final String sentBy;
  final String message;

  SendTextMessageEvent({
    required this.chatId,
    required this.sentBy,
    required this.message,
  });

  @override
  List<Object?> get props => [chatId, sentBy, message];
}

class SendImageMessageEvent extends SendMessageEvent {
  final String chatId;
  final String sentBy;
  final File imageFile;

  SendImageMessageEvent({
    required this.chatId,
    required this.sentBy,
    required this.imageFile,
  });

  @override
  List<Object?> get props => [chatId, sentBy, imageFile];
}

class SendAudioMessageEvent extends SendMessageEvent {
  final String chatId;
  final String sentBy;
  final File audioFile;

  SendAudioMessageEvent({
    required this.chatId,
    required this.sentBy,
    required this.audioFile,
  });

  @override
  List<Object?> get props => [chatId, sentBy, audioFile];
}
