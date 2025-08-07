import '../../domain/entities/appointment_graph_entity.dart';

class AppointmentGraphModel extends AppointmentGraphEntity {
  AppointmentGraphModel(
      {required super.totalEarnings,
      required super.totalCompleted,
      required super.totalCancelled,
      required super.graphData});

  factory AppointmentGraphModel.fromJson(Map<String, dynamic> json) {
    return AppointmentGraphModel(
      totalEarnings: json['totalEarnings'] ?? 0,
      totalCompleted: json['totalCompleted'] ?? 0,
      totalCancelled: json['totalCancelled'] ?? 0,
      graphData: json['data'] != null
          ? (json['data'] as List)
          .map((e) =>
          GraphDataModel.fromJson(e as Map<String, dynamic>))
          .toList()
          : <GraphEntity>[],
    );
  }

  factory AppointmentGraphModel.fromEntity(AppointmentGraphEntity entity) {
    return AppointmentGraphModel(
      totalEarnings: entity.totalEarnings,
      totalCompleted: entity.totalCompleted,
      totalCancelled: entity.totalCancelled,
      graphData: entity.graphData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalEarnings': totalEarnings,
      'totalCompleted': totalCompleted,
      'totalCancelled': totalCancelled,
      'graphData': graphData,
    };
  }
}

class GraphDataModel extends GraphEntity {
  GraphDataModel(
      {required super.month,
      required super.completed,
      required super.cancelled});

  factory GraphDataModel.fromJson(Map<String, dynamic> json) {
    return GraphDataModel(
      month: json['month'] ?? "",
      completed: json['completed'] ?? "",
      cancelled: json['cancelled'] ?? 0,
    );
  }

  factory GraphDataModel.fromEntity(GraphEntity entity) {
    return GraphDataModel(
      month: entity.month,
      completed: entity.completed,
      cancelled: entity.cancelled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'month': month,
      'completed': completed,
      'cancelled': cancelled,
    };
  }
}
