import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:therapist/features/chats/domain/use_cases/send_audio_message_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/send_image_message_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/use_cases/send_text_message_use_case.dart';

part 'send_message_event.dart';
part 'send_message_state.dart';

class SendMessageBloc extends Bloc<SendMessageEvent, SendMessageState> {
  final SendTextMessageUsecase sendTextMessageUsecase;
  final SendImageMessageUsecase sendImageMessageUsecase;
  final SendAudioMessageUsecase sendAudioMessageUsecase;

  SendMessageBloc({
    required this.sendTextMessageUsecase,
    required this.sendImageMessageUsecase,
    required this.sendAudioMessageUsecase,
  }) : super(SendMessageInitial()) {
    on<SendMessageEvent>((event, emit) {});
    on<SendTextMessageEvent>(_onSendTextMessage);
    on<SendImageMessageEvent>(_onSendImageMessage);
    on<SendAudioMessageEvent>(_onSendAudioMessage);
  }

  Future<void> _onSendTextMessage(
      SendTextMessageEvent event, Emitter<SendMessageState> emit) async {
    emit(SendingMessage());
    final result = await sendTextMessageUsecase(SendTextParams(
        chatId: event.chatId, sentBy: event.sentBy, message: event.message));

    result.fold(
      (failure) =>
          emit(SendMessageFailure(failure.message ?? 'An error occurred')),
      (_) => emit(MessageSent()),
    );
  }

  Future<void> _onSendImageMessage(
      SendImageMessageEvent event, Emitter<SendMessageState> emit) async {
    emit(SendingMessage());
    final result = await sendImageMessageUsecase(SendImageParams(
        chatId: event.chatId,
        sentBy: event.sentBy,
        imageFile: event.imageFile));

    result.fold(
      (failure) =>
          emit(SendMessageFailure(failure.message ?? 'An error occurred')),
      (_) => emit(MessageSent()),
    );
  }

  Future<void> _onSendAudioMessage(
      SendAudioMessageEvent event, Emitter<SendMessageState> emit) async {
    emit(SendingMessage());
    final result = await sendAudioMessageUsecase(SendAudioParams(
        chatId: event.chatId,
        sentBy: event.sentBy,
        audioFile: event.audioFile));

    result.fold(
      (failure) =>
          emit(SendMessageFailure(failure.message ?? 'An error occurred')),
      (_) => emit(MessageSent()),
    );
  }
}
