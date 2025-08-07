import '../../domain/entities/live_chat_graph_entity.dart';

class LiveChatGraphModel extends LiveChatGraphEntity {
  LiveChatGraphModel(
      {required super.totalEarnings,
      required super.totalSessions,
      required super.totalDuration,
      required super.liveGraphData});

  factory LiveChatGraphModel.fromJson(Map<String, dynamic> json) {
    return LiveChatGraphModel(
      totalEarnings: json['totalEarnings'] ?? 0,
      totalSessions: json['totalCompleted'] ?? 0,
      totalDuration: json['totalCancelled'] ?? 0,
      liveGraphData: json['data'] != null
          ? (json['data'] as List)
              .map((e) => LiveGraphModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : <LiveGraphEntity>[],
    );
  }

  factory LiveChatGraphModel.fromEntity(LiveChatGraphEntity entity) {
    return LiveChatGraphModel(
      totalEarnings: entity.totalEarnings,
      totalSessions: entity.totalSessions,
      totalDuration: entity.totalDuration,
      liveGraphData: entity.liveGraphData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalEarnings': totalEarnings,
      'totalSessions': totalSessions,
      'totalDuration': totalDuration,
      'liveGraphData': liveGraphData,
    };
  }
}

class LiveGraphModel extends LiveGraphEntity {
  LiveGraphModel({
    required super.month,
    required super.sessions,
    required super.totalDuration,
    required super.earnings,
  });

  factory LiveGraphModel.fromJson(Map<String, dynamic> json) {
    return LiveGraphModel(
      month: json['month'] ?? "",
      sessions: json['completed'] ?? 0,
      totalDuration: json['cancelled'] ?? 0,
      earnings: json['cancelled'] ?? 0,
    );
  }

  factory LiveGraphModel.fromEntity(LiveGraphEntity entity) {
    return LiveGraphModel(
      month: entity.month,
      sessions: entity.sessions,
      totalDuration: entity.totalDuration,
      earnings: entity.earnings,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'month': month,
      'sessions': sessions,
      'totalDuration': totalDuration,
      'earnings': earnings,
    };
  }
}
