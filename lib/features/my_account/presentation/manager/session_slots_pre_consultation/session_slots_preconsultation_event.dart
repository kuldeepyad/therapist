
import 'package:equatable/equatable.dart';

sealed class SessionSlotsPreconsultationEvent extends Equatable {
  const SessionSlotsPreconsultationEvent();

  @override
  List<Object?> get props => [];
}

class GetSessionSlotsPreconsultationEvent extends SessionSlotsPreconsultationEvent {
  final String token;
  final String therapistId;
  final bool priceType;

  const GetSessionSlotsPreconsultationEvent({
    required this.token,
    required this.therapistId,
    required this.priceType,
  });

  @override
  List<Object?> get props => [token, therapistId,priceType];
}