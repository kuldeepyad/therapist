
import 'package:equatable/equatable.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';

sealed class ConsultantPricingState extends Equatable {
  const ConsultantPricingState();
  @override
  List<Object> get props => [];
}

class ConsultantPricingInitial extends ConsultantPricingState {}

class ConsultantPricingLoading extends ConsultantPricingState {}

class ConsultantPricingSuccess extends ConsultantPricingState {
  final SessionPricingEntity pricingEntity;

  const ConsultantPricingSuccess({required this.pricingEntity});

  @override
  List<Object> get props => [pricingEntity];
}

class ConsultantPricingError extends ConsultantPricingState {
  final int statusCode;
  final String message;

  const ConsultantPricingError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
