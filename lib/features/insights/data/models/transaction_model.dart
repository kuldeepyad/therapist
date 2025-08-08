import '../../domain/entities/transaction_entity.dart';

class TransactionModel extends TransactionEntity {
  const TransactionModel({
    required super.id,
    required super.orderId,
    required super.paymentId,
    required super.amount,
    required super.appointmentId,
    required super.userId,
    required super.therapistId,
    required super.name,
    required super.direction,
    required super.date,
    required super.time,
    required super.type,
    required super.status,
    required super.therapistEarning,
  });

  /// Factory constructor to create a TransactionModel from a JSON map.
  /// This implementation is robust and provides default values to prevent
  /// crashing on malformed or incomplete API responses.
  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['_id'] as String? ?? '',
      orderId: json['order_id'] as String? ?? '',
      paymentId: json['payment_id'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      appointmentId: json['appointment_id'] as String? ?? '',
      userId: json['user_id'] as String? ?? '',
      therapistId: json['therapist_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      direction: TransactionDirection.fromString(json['drcr'] as String?),
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      time: json['time'] as String? ?? '',
      type: TransactionType.fromString(json['type'] as String?),
      status: TransactionStatus.fromString(json['status'] as String?),
      therapistEarning: (json['therapist_earning'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'order_id': orderId,
      'payment_id': paymentId,
      'amount': amount,
      'appointment_id': appointmentId,
      'user_id': userId,
      'therapist_id': therapistId,
      'name': name,
      'drcr': direction.name,
      'date': date.toIso8601String(),
      'time': time,
      'type': type.name,
      'status': status.name,
      'therapist_earning': therapistEarning,
    };
  }
}
