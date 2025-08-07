import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:therapist/features/chats/domain/use_cases/toggle_live_status_usecase.dart'; // Correctly import your new use case

part 'toggle_live_status_event.dart';
part 'toggle_live_status_state.dart';

class ToggleLiveStatusBloc extends Bloc<ToggleLiveStatusEvent, ToggleLiveStatusState> {
  final ToggleLiveStatusUsecase toggleLiveStatusUsecase;

  ToggleLiveStatusBloc({required this.toggleLiveStatusUsecase})
      : super(ToggleLiveStatusInitial()) {
    on<ToggleLiveStatusEvent>((event, emit) {});
    on<ToggleStatusEvent>(_onToggleStatus);
  }

  Future<void> _onToggleStatus(
      ToggleStatusEvent event, Emitter<ToggleLiveStatusState> emit) async {
    emit(TogglingLiveStatus()); // Emit a loading state

    final result = await toggleLiveStatusUsecase(ToggleLiveStatusParams(
      token: event.token,
      therapistId: event.therapistId,
      liveStatus: event.liveStatus,
    ));

    result.fold(
          (failure) => emit(ToggleLiveStatusFailure(failure.message ?? 'Failed to update status')),
          (newStatus) => emit(ToggleLiveStatusSuccess(newStatus: newStatus)),
    );
  }
}