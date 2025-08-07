class SessionNotesEntity {
  final String id;
  final String appointmentId;
  final String userId;
  final String therapistId;
  final String diagnosticImpression;
  final String sessionFocus;
  final String observations;
  final String clientGoals;
  final String therapeuticIntervention;
  final String tasksGiven;
  final String plannedIntervention;
  final String importantNotes;
  final String attachment;
  final String noteStatus;
  final DateTime createdAt;
  final String diagnostic;
  final List<SharedWithEntity> sharedWith;

  const SessionNotesEntity({
    required this.id,
    required this.appointmentId,
    required this.userId,
    required this.therapistId,
    required this.diagnosticImpression,
    required this.sessionFocus,
    required this.observations,
    required this.clientGoals,
    required this.therapeuticIntervention,
    required this.tasksGiven,
    required this.plannedIntervention,
    required this.importantNotes,
    required this.attachment,
    required this.noteStatus,
    required this.createdAt,
    required this.diagnostic,
    required this.sharedWith,
  });
}

class SharedWithEntity {
  final String id;
  final String data;

  const SharedWithEntity({
    required this.id,
    required this.data,
  });
}
