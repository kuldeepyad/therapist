part of 'expertise_bloc.dart';

sealed class ExpertiseState extends Equatable {
  const ExpertiseState();

  @override
  List<Object?> get props => [];
}

final class ExpertiseInitial extends ExpertiseState {}

class ExpertiseLoading extends ExpertiseState {}

class ExpertiseLoaded extends ExpertiseState {
  final List<ExpertiseEntity> expertises;

  const ExpertiseLoaded({required this.expertises});

  @override
  List<Object?> get props => [expertises];
}

class ExpertiseReadAll extends ExpertiseState {}

class ExpertiseError extends ExpertiseState {
  final int statusCode;
  final String message;

  const ExpertiseError({required this.statusCode, required this.message});

  @override
  List<Object?> get props => [statusCode, message];
}
