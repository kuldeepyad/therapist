import 'package:bloc/bloc.dart';
import 'package:therapist/features/chats/domain/use_cases/get_messages_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/error/app_failures.dart';
import '../../../domain/entities/messages_entity.dart';

part 'messages_event.dart';
part 'messages_state.dart';

class MessagesBloc extends Bloc<MessagesEvent, MessagesState> {
  final GetMessagesUsecase getMessagesUsecase;

  MessagesBloc({required this.getMessagesUsecase}) : super(MessagesInitial()) {
    on<MessagesEvent>((event, emit) {});
    on<GetMessagesEvent>(_onGetMessages);
  }

  Future<void> _onGetMessages(
      GetMessagesEvent event, Emitter<MessagesState> emit) async {
    emit(MessagesLoading());
    await emit.forEach<Either<Failure, List<MessagesEntity>>>(
      getMessagesUsecase(event.chatId),
      onData: (result) {
        return result.fold(
          (failure) {
            return MessagesFailure(failure.message ?? 'An error occurred');
          },
          (messages) => MessagesLoaded(messages),
        );
      },
      onError: (error, stackTrace) {
        return MessagesFailure('Failed to load chats.');
      },
    );
  }
}
