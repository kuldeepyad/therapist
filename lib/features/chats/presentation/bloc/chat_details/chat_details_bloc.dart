import 'package:bloc/bloc.dart';
import 'package:therapist/features/chats/domain/use_cases/check_create_chat_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/update_chat_session_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/chats_entity.dart';

part 'chat_details_event.dart';
part 'chat_details_state.dart';

class ChatDetailsBloc extends Bloc<ChatDetailsEvent, ChatDetailsState> {
  final CheckOrCreateChatUsecase checkOrCreateChat;
  final UpdateChatSessionUsecase updateChatSessionUsecase;

  ChatDetailsBloc(
      {required this.checkOrCreateChat, required this.updateChatSessionUsecase})
      : super(ChatsInitial()) {
    on<ChatDetailsEvent>((event, emit) {});
    on<CheckOrCreateChatEvent>(_onCheckOrCreateChat);
    on<UpdateChatSessionEvent>(_onUpdateChatSessionEvent);
  }

  Future<void> _onCheckOrCreateChat(
      CheckOrCreateChatEvent event, Emitter<ChatDetailsState> emit) async {
    emit(ChatDetailsLoading());
    final result = await checkOrCreateChat(CheckOrCreateChatParams(
        user: event.user,
        targetUser: event.targetUser,
        sessionId: event.sessionId));

    result.fold(
      (failure) =>
          emit(ChatDetailsFailure(failure.message ?? 'An error occurred')),
      (chat) => emit(ChatDetailsLoaded(chat)),
    );
  }

  Future<void> _onUpdateChatSessionEvent(
      UpdateChatSessionEvent event, Emitter<ChatDetailsState> emit) async {
    emit(ChatDetailsLoading());
    final result = await updateChatSessionUsecase(UpdateChatSessionParams(
        chatId: event.chatId,
        sessionId: event.sessionId,
        duration: event.duration));

    result.fold(
      (failure) =>
          emit(ChatDetailsFailure(failure.message ?? 'An error occurred')),
      (_) => emit(ChatDetailsUpdated()),
    );
  }
}
