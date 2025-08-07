import 'package:therapist/features/sessions/domain/entities/session_notes_entity.dart';

class SessionNotesModel extends SessionNotesEntity {
  SessionNotesModel(
      {required super.id,
      required super.appointmentId,
      required super.userId,
      required super.therapistId,
      required super.diagnosticImpression,
      required super.sessionFocus,
      required super.observations,
      required super.clientGoals,
      required super.therapeuticIntervention,
      required super.tasksGiven,
      required super.plannedIntervention,
      required super.importantNotes,
      required super.attachment,
      required super.noteStatus,
      required super.createdAt,
      required super.diagnostic,
      required super.sharedWith});

  factory SessionNotesModel.fromJson(Map<String, dynamic> json) {
    return SessionNotesModel(
      id: json['_id'] ?? "",
      appointmentId: json['appointmentId'] ?? "",
      userId: json['userId'] ?? 0,
      therapistId: json['therapistId'] ?? "",
      diagnosticImpression: json['diagnosticImpression'] ?? "",
      sessionFocus: json['sessionFocus'] ?? 0,
      observations: json['observations'] ?? "",
      clientGoals: json['clientGoals'] ?? "",
      therapeuticIntervention: json['therapeuticIntervention'] ?? "",
      tasksGiven: json['tasksGiven'] ?? "",
      plannedIntervention: json['plannedIntervention'] ?? "",
      importantNotes: json['importantNotes'] ?? "",
      attachment: json['attachment'] ?? "",
      noteStatus: json['noteStatus'] ?? "",
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      diagnostic: json['diagnostic'] ?? "",
      sharedWith: json['sharedWith'] != null
          ? (json['sharedWith'] as List)
              .map((e) => SharedWithModel.fromJson(e as Map<String, dynamic>))
              .toList()
          : <SharedWithModel>[],
    );
  }

  factory SessionNotesModel.fromEntity(SessionNotesEntity entity) {
    return SessionNotesModel(
        id: entity.id,
        appointmentId: entity.appointmentId,
        userId: entity.userId,
        therapistId: entity.therapistId,
        diagnosticImpression: entity.diagnosticImpression,
        sessionFocus: entity.sessionFocus,
        observations: entity.observations,
        clientGoals: entity.clientGoals,
        therapeuticIntervention: entity.therapeuticIntervention,
        tasksGiven: entity.tasksGiven,
        plannedIntervention: entity.plannedIntervention,
        importantNotes: entity.importantNotes,
        attachment: entity.attachment,
        noteStatus: entity.noteStatus,
        createdAt: entity.createdAt,
        diagnostic: entity.diagnostic,
        sharedWith: entity.sharedWith);
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'appointmentId': appointmentId,
      'userId': userId,
      'therapistId': therapistId,
      'diagnosticImpression': diagnosticImpression,
      'sessionFocus': sessionFocus,
      'observations': observations,
      'clientGoals': clientGoals,
      'therapeuticIntervention': therapeuticIntervention,
      'tasksGiven': tasksGiven,
      'plannedIntervention': plannedIntervention,
      'importantNotes': importantNotes,
      'attachment': attachment,
      'noteStatus': noteStatus,
      'created_at': createdAt,
      'diagnostic': diagnostic,
      'sharedWith': sharedWith,
    };
  }
}

class SharedWithModel extends SharedWithEntity {
  SharedWithModel({required super.id, required super.data});

  factory SharedWithModel.fromJson(Map<String, dynamic> json) {
    return SharedWithModel(
      id: json['name'] ?? "",
      data: json['specialization'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': id,
      'specialization': data,
    };
  }
}
