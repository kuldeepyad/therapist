class LiveChatGraphEntity {
  final int totalEarnings;
  final int totalSessions;
  final int totalDuration;
  final List<LiveGraphEntity> liveGraphData;

  LiveChatGraphEntity({
    required this.totalEarnings,
    required this.totalSessions,
    required this.totalDuration,
    required this.liveGraphData,
  });
}

class LiveGraphEntity {
  final String month;
  final int sessions;
  final int totalDuration;
  final int earnings;

  LiveGraphEntity({
    required this.month,
    required this.sessions,
    required this.totalDuration,
    required this.earnings,
  });
}
