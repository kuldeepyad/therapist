import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/live_chat_graph_entity.dart';
import '../../../domain/use_cases/live_chat_graph_usecase.dart';

part 'live_chat_graph_event.dart';
part 'live_chat_graph_state.dart';

class LiveChatGraphBloc extends Bloc<LiveChatGraphEvent, LiveChatGraphState> {
  final GetLiveChatGraphUsecase getLiveChatGraphUsecase;

  LiveChatGraphBloc({
    required this.getLiveChatGraphUsecase,
  }) : super(LiveChatGraphInitial()) {
    on<LiveChatGraphEvent>((event, emit) {});
    on<GetLiveChatGraph>(_onGetLiveChatGraphs);
  }

  Future<void> _onGetLiveChatGraphs(GetLiveChatGraph event,
      Emitter<LiveChatGraphState> emit) async {
    emit(LiveChatGraphLoading());
    final failureOrSuccess = await getLiveChatGraphUsecase(
      event.token,
    );

    failureOrSuccess.fold(
          (failure) => emit(LiveChatGraphError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (liveChatGraphs) =>
          emit(LiveChatGraphSuccess( liveChatGraph: liveChatGraphs)),
    );
  }
}
