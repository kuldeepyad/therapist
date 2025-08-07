part of 'read_message_bloc.dart';

sealed class ReadMessageEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReadTextMessageEvent extends ReadMessageEvent {
  final String chatId;
  final String therapistId;

  ReadTextMessageEvent({
    required this.chatId,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [chatId,therapistId];
}

