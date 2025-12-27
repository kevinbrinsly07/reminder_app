import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/appointment.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get appointments for current user
  Stream<List<Appointment>> getAppointments(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('appointments')
        .orderBy('dateTime')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Appointment.fromMap(doc.id, doc.data()))
            .toList());
  }

  // Add appointment
  Future<void> addAppointment(String userId, Appointment appointment) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('appointments')
        .add(appointment.toMap());
  }

  // Update appointment
  Future<void> updateAppointment(String userId, String appointmentId, Map<String, dynamic> updates) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('appointments')
        .doc(appointmentId)
        .update(updates);
  }

  // Delete appointment
  Future<void> deleteAppointment(String userId, String appointmentId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('appointments')
        .doc(appointmentId)
        .delete();
  }
}