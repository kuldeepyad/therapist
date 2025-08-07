class AppointmentGraphEntity {
  final int totalEarnings;
  final int totalCompleted;
  final int totalCancelled;
  final List<GraphEntity> graphData;

  AppointmentGraphEntity({
    required this.totalEarnings,
    required this.totalCompleted,
    required this.totalCancelled,
    required this.graphData,
  });
}


class GraphEntity {
  final String month;
  final int completed;
  final int cancelled;

  GraphEntity({
    required this.month,
    required this.completed,
    required this.cancelled,
  });

}