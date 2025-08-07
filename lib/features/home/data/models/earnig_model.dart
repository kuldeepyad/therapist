// In earning_model.dart

import '../../domain/entities/earning_enitity.dart';

class EarningModel extends EarningEntity {
  EarningModel({
    required super.totalEarnings,
    required super.receivedAmount,
    required super.dueAmount,
    required super.appointmentsCount,
    required super.preconsultationsCount,
    required super.liveChatCount,
  });

  factory EarningModel.fromJson(Map<String, dynamic> json) {
    // This robust parsing is now applied to EVERY field.
    return EarningModel(
      totalEarnings: (json['totalEarnings'] as num?)?.toDouble() ?? 0.0,
      receivedAmount: (json['receivedAmount'] as num?)?.toDouble() ?? 0.0,
      dueAmount: (json['dueAmount'] as num?)?.toDouble() ?? 0.0,
      appointmentsCount: (json['appointmentsCount'] as num?)?.toDouble() ?? 0.0,
      preconsultationsCount: (json['preconsultationsCount'] as num?)?.toDouble() ?? 0.0,
      liveChatCount: (json['liveChatCount'] as num?)?.toDouble() ?? 0.0,
    );
  }

  factory EarningModel.fromEntity(EarningEntity entity) {
    return EarningModel(
      totalEarnings: entity.totalEarnings,
      receivedAmount: entity.receivedAmount,
      dueAmount: entity.dueAmount,
      appointmentsCount: entity.appointmentsCount,
      preconsultationsCount: entity.preconsultationsCount,
      liveChatCount: entity.liveChatCount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalEarnings': totalEarnings,
      'receivedAmount': receivedAmount,
      'dueAmount': dueAmount,
      'appointmentsCount': appointmentsCount,
      'preconsultationsCount': preconsultationsCount,
      'liveChatCount': liveChatCount,
    };
  }
}