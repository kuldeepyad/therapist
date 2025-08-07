part of 'earning_bloc.dart';

sealed class EarningEvent extends Equatable {
  const EarningEvent();

  @override
  List<Object?> get props => [];
}

class GetEarningEvent extends EarningEvent {
  final String token;
  final String endDate;
  final String startDate;
  final String therapistId;

  const GetEarningEvent({
    required this.token,
    required this.endDate,
    required this.startDate,
    required this.therapistId,

  });

  @override
  List<Object?> get props => [token, endDate, startDate,therapistId];
}