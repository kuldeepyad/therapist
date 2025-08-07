
import 'package:equatable/equatable.dart';

sealed class SessionSlotsInPersonEvent extends Equatable {
  const SessionSlotsInPersonEvent();

  @override
  List<Object?> get props => [];
}

class GetSessionSlotsInPersonEvent extends SessionSlotsInPersonEvent {
  final String token;
  final String therapistId;
  final bool priceType;

  const GetSessionSlotsInPersonEvent({
    required this.token,
    required this.therapistId,
    required this.priceType,
  });

  @override
  List<Object?> get props => [token, therapistId,priceType];
}