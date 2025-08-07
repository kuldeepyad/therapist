class ReferEntity {
  final String id;
  final String name;
  final String phone;
  final String sessionNoteStatus;
  final String notes;
  final String referralId;
  final String type;
  final List<ReferToEntity> referredTo;



  const ReferEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.sessionNoteStatus,
    required this.notes,
    required this.referralId,
    required this.type,
    required this.referredTo,

  });
}

class ReferToEntity {
  final String name;
  final String concern;
  final String gender;
  final String referralStatus;



  const ReferToEntity( {
    required this.name,
    required this.concern,
    required this.gender,
    required this.referralStatus,

  });
}



