import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

/// Semua operasi CRUD tugas ke Firestore ada di sini.
/// Struktur koleksi: tasks/{taskId} dengan field ownerId untuk filter per user.
class TaskService {
  final CollectionReference _tasksRef =
      FirebaseFirestore.instance.collection('tasks');

  Stream<List<TaskModel>> getTasks(String uid) {
    return _tasksRef
        .where('ownerId', isEqualTo: uid)
        .orderBy('deadline')
        .snapshots()
        .map((snap) => snap.docs
            .map((d) =>
                TaskModel.fromMap(d.id, d.data() as Map<String, dynamic>))
            .toList());
  }

  Future<void> addTask(TaskModel task) async {
    await _tasksRef.add(task.toMap());
  }

  Future<void> updateTask(TaskModel task) async {
    await _tasksRef.doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String taskId) async {
    await _tasksRef.doc(taskId).delete();
  }

  Future<void> toggleSelesai(String taskId, bool selesai) async {
    await _tasksRef.doc(taskId).update({
      'selesai': selesai,
      'progress': selesai ? 1.0 : 0.0,
    });
  }
}
