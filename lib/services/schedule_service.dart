import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/schedule_model.dart';

class ScheduleService {
  Stream<List<ScheduleModel>> getSchedules(String uid) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('schedules')
        .snapshots()
        .map((snap) => snap.docs
        .map((d) => ScheduleModel.fromMap(d.id, d.data()))
        .toList());
  }
}