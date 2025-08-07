part of 'speciality_bloc.dart';

sealed class SpecialityEvent extends Equatable {
  const SpecialityEvent();
  @override
  List<Object?> get props => [];
}

class FetchSpecialityEvent extends SpecialityEvent {
  final String token;

  const FetchSpecialityEvent({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
