part of 'states_bloc.dart';

sealed class StatesEvent extends Equatable {
  const StatesEvent();
  @override
  List<Object?> get props => [];
}

class FetchStatesEvent extends StatesEvent {
  final String token;

  const FetchStatesEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
