part of 'earning_bloc.dart';

sealed class EarningState extends Equatable {
  const EarningState();

  @override
  List<Object> get props => [];
}

class EarningInitial extends EarningState {}

class EarningLoading extends EarningState {}

class EarningSuccess extends EarningState {
  final EarningEntity earning;

  const EarningSuccess({required this.earning});

  @override
  List<Object> get props => [earning];
}

class EarningError extends EarningState {
  final int statusCode;
  final String message;

  const EarningError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
