

import 'package:equatable/equatable.dart';

sealed class ConsultantPricingEvent extends Equatable {
  const ConsultantPricingEvent();
  @override
  List<Object?> get props => [];
}

class PricingEvent extends ConsultantPricingEvent {
  final String token;
  final String id;

  const PricingEvent({
    required this.token,
    required this.id,
  });

  @override
  List<Object?> get props => [token,id];
}