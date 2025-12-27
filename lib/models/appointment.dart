import 'package:cloud_firestore/cloud_firestore.dart';

class Appointment {
  final String id;
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final DateTime dateTime;
  final String status; // 'scheduled', 'confirmed', 'completed'
  final bool reminderSent24h;
  final bool reminderSent1h;
  final DateTime createdAt;
  final DateTime updatedAt;

  Appointment({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.customerEmail,
    required this.dateTime,
    required this.status,
    this.reminderSent24h = false,
    this.reminderSent1h = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Appointment.fromMap(String id, Map<String, dynamic> data) {
    return Appointment(
      id: id,
      customerName: data['customerName'],
      customerPhone: data['customerPhone'],
      customerEmail: data['customerEmail'],
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      status: data['status'],
      reminderSent24h: data['reminderSent24h'] ?? false,
      reminderSent1h: data['reminderSent1h'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'customerName': customerName,
      'customerPhone': customerPhone,
      'customerEmail': customerEmail,
      'dateTime': Timestamp.fromDate(dateTime),
      'status': status,
      'reminderSent24h': reminderSent24h,
      'reminderSent1h': reminderSent1h,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}