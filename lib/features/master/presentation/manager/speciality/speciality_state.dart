part of 'speciality_bloc.dart';

sealed class SpecialityState extends Equatable {
  const SpecialityState();

  @override
  List<Object?> get props => [];
}

final class SpecialityInitial extends SpecialityState {}

class SpecialityLoading extends SpecialityState {}

class SpecialityLoaded extends SpecialityState {
  final List<SpecialityEntity> specialities;

  const SpecialityLoaded({required this.specialities});

  @override
  List<Object?> get props => [specialities];
}

class SpecialityReadAll extends SpecialityState {}

class SpecialityError extends SpecialityState {
  final int statusCode;
  final String message;

  const SpecialityError({required this.statusCode, required this.message});

  @override
  List<Object?> get props => [statusCode, message];
}
