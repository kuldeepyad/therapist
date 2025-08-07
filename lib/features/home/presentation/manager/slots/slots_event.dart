part of 'slots_bloc.dart';

sealed class SlotsEvent extends Equatable {
  const SlotsEvent();

  @override
  List<Object?> get props => [];
}

class GetSessionSlotsEvent extends SlotsEvent {
  final String token;
  final String therapistId;
  final String date;

  const GetSessionSlotsEvent({
    required this.token,
    required this.therapistId,
    required this.date,
  });

  @override
  List<Object?> get props => [token, therapistId, date];
}

class GetPreconsultationSlotsEvent extends SlotsEvent {
  final String token;
  final String date;

  const GetPreconsultationSlotsEvent({
    required this.token,
    required this.date,
  });

  @override
  List<Object?> get props => [token, date];
}
