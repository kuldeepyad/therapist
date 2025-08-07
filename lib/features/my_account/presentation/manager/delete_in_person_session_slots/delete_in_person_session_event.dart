part of 'delete_in_person_session_bloc.dart';

// @immutable
// sealed class DeleteInPersonSessionEvent {}


sealed class DeleteInPersonSessionEvent extends Equatable {
  const DeleteInPersonSessionEvent();

  @override
  List<Object?> get props => [];
}

class GetDeleteInPersonSessionEvent extends DeleteInPersonSessionEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;

  const GetDeleteInPersonSessionEvent({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
  });

  @override
  List<Object?> get props => [token, therapistId,day,startTime,endTime];
}