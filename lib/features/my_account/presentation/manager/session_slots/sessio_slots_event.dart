
import 'package:equatable/equatable.dart';

sealed class SessionSlotsEvent extends Equatable {
  const SessionSlotsEvent();

  @override
  List<Object?> get props => [];
}

class GetSessionSlotsEvent extends SessionSlotsEvent {
  final String token;
  final String therapistId;
  final bool priceType;

  const GetSessionSlotsEvent({
    required this.token,
    required this.therapistId,
    required this.priceType,
  });

  @override
  List<Object?> get props => [token, therapistId,priceType];
}