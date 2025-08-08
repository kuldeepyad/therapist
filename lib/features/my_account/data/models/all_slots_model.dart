import '../../domain/entities/all_slots_entity.dart';
import '../../domain/entities/slot_entity.dart';
import 'slot_model.dart';

class AllSlotsModel extends AllSlotsEntity {
  const AllSlotsModel({required super.slotsByDay});

  factory AllSlotsModel.fromJson(List<dynamic> jsonSlotsList) {
    final Map<DayOfWeek, List<SlotEntity>> parsedSlots = {};

    // Iterate through the outer list with an index (0 to 6)
    for (int i = 0; i < jsonSlotsList.length; i++) {
      final daySlotList = jsonSlotsList[i] as List<dynamic>? ?? [];

      // Map the outer list index to the correct DayOfWeek enum value
      final day = DayOfWeek.fromApiInt(i);

      if (day != DayOfWeek.unknown) {
        // Parse the inner list of slot objects into a List<SlotModel>
        final List<SlotModel> slotsForThisDay = daySlotList
            .map((slotJson) =>
            SlotModel.fromJson(slotJson as Map<String, dynamic>))
            .toList();

        // This assignment now works correctly because List<SlotModel> can be
        // assigned to a variable of type List<SlotEntity>.
        parsedSlots[day] = slotsForThisDay;
      }
    }
    // The `parsedSlots` variable now has the correct type for the constructor.
    return AllSlotsModel(slotsByDay: parsedSlots);
  }

  List<List<Map<String, dynamic>>> toJson() {
    final List<List<Map<String, dynamic>>> jsonList =
    List.generate(7, (_) => []);

    // Iterate through the map to populate the list at the correct index.
    slotsByDay.forEach((day, slots) {
      if (day != DayOfWeek.unknown) {
        final dayIndex = day.index;
        // Ensure the list is long enough (it should be, but this is safe).
        if (dayIndex < jsonList.length) {
          // We need to cast back to SlotModel to call the specific .toJson() method
          final modelSlots = slots.cast<SlotModel>();
          jsonList[dayIndex] = modelSlots.map((slot) => slot.toJson()).toList();
        }
      }
    });

    return jsonList;
  }
}