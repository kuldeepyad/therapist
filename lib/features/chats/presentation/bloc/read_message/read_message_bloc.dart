import 'package:bloc/bloc.dart';
import 'package:therapist/features/chats/domain/use_cases/read_messages_use_case.dart';
import 'package:equatable/equatable.dart';

part 'read_message_event.dart';
part 'read_message_state.dart';

class ReadMessageBloc extends Bloc<ReadMessageEvent, ReadMessageState> {
  final ReadMessagesUsecase readMessagesUsecase;

  ReadMessageBloc({required this.readMessagesUsecase})
      : super(ReadMessageInitial()) {
    on<ReadMessageEvent>((event, emit) {});
    on<ReadTextMessageEvent>(_onReadMessage);
  }

  Future<void> _onReadMessage(
      ReadTextMessageEvent event, Emitter<ReadMessageState> emit) async {
    emit(ReadingMessage());
    final result = await readMessagesUsecase(
        ReadMessageParams(chatId: event.chatId, userId: event.therapistId));

    result.fold(
      (failure) =>
          emit(ReadMessageFailure(failure.message ?? 'An error occurred')),
      (_) => emit(MessageRead()),
    );
  }
}
