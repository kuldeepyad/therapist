

import 'package:equatable/equatable.dart';

sealed class GenerateSessionSlotsState extends Equatable {
  const GenerateSessionSlotsState();

  @override
  List<Object> get props => [];
}

class GenerateSessionSlotsInitial extends GenerateSessionSlotsState {}

class GenerateSessionSlotsLoading extends GenerateSessionSlotsState {}

class GenerateSessionSlotsSuccess extends GenerateSessionSlotsState {}
class DeleteSessionSlotsSuccess extends GenerateSessionSlotsState {}

class GenerateSessionSlotsError extends GenerateSessionSlotsState {
  final int statusCode;
  final String message;

  const GenerateSessionSlotsError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}