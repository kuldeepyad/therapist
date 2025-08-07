class SessionSlotsEntity {
  final int day;
  final List<SlotEntity>? slots;

  SessionSlotsEntity({
    required this.day,
     this.slots,
  });
}

class SlotEntity {
  final String scheduleFrom;
  final String scheduleTo;
  final int bookedStatus;

  SlotEntity({
    required this.scheduleFrom,
    required this.scheduleTo,
    required this.bookedStatus,
  });
}
