class SessionSlotsEntity {
  final int day;
  final List<SlotsEntity>? slots;

  SessionSlotsEntity({
    required this.day,
    this.slots,
  });
}

class SlotsEntity {
  final String scheduleFrom;
  final String scheduleTo;
  final int bookedStatus;

  SlotsEntity({
    required this.scheduleFrom,
    required this.scheduleTo,
    required this.bookedStatus,
  });
}
