part of 'slots_bloc.dart';

sealed class SlotsState extends Equatable {
  const SlotsState();

  @override
  List<Object> get props => [];
}

// --- States for Fetching Slots ---

final class SlotsInitial extends SlotsState {}

final class SlotsLoading extends SlotsState {}

final class SlotsLoaded extends SlotsState {
  final AllSlotsEntity allSlots;

  const SlotsLoaded({required this.allSlots});

  @override
  List<Object> get props => [allSlots];
}

final class SlotsError extends SlotsState {
  final String message;
  final int statusCode;

  const SlotsError({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}


// --- States for Create/Delete Actions ---

final class SlotActionLoading extends SlotsState {}

final class SlotActionSuccess extends SlotsState {
  final String? message; // Optional success message, e.g., "Slot created!"

  const SlotActionSuccess({this.message});

  @override
  List<Object> get props => [message ?? ''];
}

final class SlotActionFailure extends SlotsState {
  final String message;
  final int statusCode;

  const SlotActionFailure({required this.message, required this.statusCode});

  @override
  List<Object> get props => [message, statusCode];
}