part of 'expertise_bloc.dart';

sealed class ExpertiseEvent extends Equatable {
  const ExpertiseEvent();
  @override
  List<Object?> get props => [];
}

class FetchExpertiseEvent extends ExpertiseEvent {
  final String token;

  const FetchExpertiseEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
