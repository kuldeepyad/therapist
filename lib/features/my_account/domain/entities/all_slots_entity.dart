import 'package:equatable/equatable.dart';
import 'slot_entity.dart';

class AllSlotsEntity extends Equatable {
  /// A map where each key is a day of the week and the value is a list of slots for that day.
  final Map<DayOfWeek, List<SlotEntity>> slotsByDay;

  const AllSlotsEntity({required this.slotsByDay});

  @override
  List<Object> get props => [slotsByDay];
}


