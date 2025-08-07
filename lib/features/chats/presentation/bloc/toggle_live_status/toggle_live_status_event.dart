part of 'toggle_live_status_bloc.dart';

sealed class ToggleLiveStatusEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ToggleStatusEvent extends ToggleLiveStatusEvent {
  final String token;
  final String therapistId;
  final bool liveStatus;

  ToggleStatusEvent({
    required this.token,
    required this.therapistId,
    required this.liveStatus,
  });

  @override
  List<Object?> get props => [token, therapistId, liveStatus];
}