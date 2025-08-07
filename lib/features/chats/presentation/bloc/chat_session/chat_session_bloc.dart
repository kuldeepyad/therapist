import 'package:bloc/bloc.dart';
import 'package:therapist/core/utils/utils.dart';
import 'package:therapist/features/chats/domain/use_cases/end_chat_session_usecase.dart';
import 'package:therapist/features/chats/domain/use_cases/start_chat_session_usecase.dart';
import 'package:equatable/equatable.dart';

part 'chat_session_event.dart';
part 'chat_session_state.dart';

class ChatSessionBloc extends Bloc<ChatSessionEvent, ChatSessionState> {
  final StartChatSessionUsecase startChatSessionUsecase;
  final EndChatSessionUsecase endChatSessionUsecase;

  ChatSessionBloc({
    required this.startChatSessionUsecase,
    required this.endChatSessionUsecase,
  }) : super(ChatSessionInitial()) {
    on<ChatSessionEvent>((event, emit) {});

    on<StartChatSessionEvent>(_onStartChatSession);
    on<EndChatSessionEvent>(_onEndChatSession);
  }

  Future<void> _onStartChatSession(
      StartChatSessionEvent event, Emitter<ChatSessionState> emit) async {
    emit(ChatSessionLoading());
    final result = await startChatSessionUsecase(StartChatSessionParams(
        token: event.token,
        clientId: event.clientId,
        therapistId: event.therapistId));

    result.fold(
      (failure) => emit(ChatSessionError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (sessionId) => emit(ChatSessionStarted(sessionId: sessionId)),
    );
  }

  Future<void> _onEndChatSession(
      EndChatSessionEvent event, Emitter<ChatSessionState> emit) async {
    emit(ChatSessionLoading());
    final result = await endChatSessionUsecase(EndChatSessionParams(
        token: event.token,
        liveChatId: event.liveChatId,
        duration: event.duration,
        price: event.price,
        endedBy: event.endedBy,
        reason: event.reason,
        reasonDesc: event.reasonDesc));

    result.fold(
      (failure) => emit(ChatSessionError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (_) => emit(ChatSessionEnded()),
    );
  }
}
