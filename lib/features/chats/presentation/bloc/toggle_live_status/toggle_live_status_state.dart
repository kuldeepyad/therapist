part of 'toggle_live_status_bloc.dart';

sealed class ToggleLiveStatusState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class ToggleLiveStatusInitial extends ToggleLiveStatusState {}

class TogglingLiveStatus extends ToggleLiveStatusState {}

class ToggleLiveStatusSuccess extends ToggleLiveStatusState {
  final bool newStatus;

  ToggleLiveStatusSuccess({required this.newStatus});

  @override
  List<Object?> get props => [newStatus];
}

class ToggleLiveStatusFailure extends ToggleLiveStatusState {
  final String message;

  ToggleLiveStatusFailure(this.message);

  @override
  List<Object?> get props => [message];
}