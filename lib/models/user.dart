import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String businessName;
  final String? phone;
  final bool smsEnabled;
  final DateTime createdAt;
  final String? fcmToken;

  UserModel({
    required this.uid,
    required this.email,
    required this.businessName,
    this.phone,
    this.smsEnabled = false,
    required this.createdAt,
    this.fcmToken,
  });

  factory UserModel.fromMap(String uid, Map<String, dynamic> data) {
    return UserModel(
      uid: uid,
      email: data['email'],
      businessName: data['businessName'],
      phone: data['phone'],
      smsEnabled: data['smsEnabled'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      fcmToken: data['fcmToken'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'businessName': businessName,
      'phone': phone,
      'smsEnabled': smsEnabled,
      'createdAt': Timestamp.fromDate(createdAt),
      'fcmToken': fcmToken,
    };
  }
}