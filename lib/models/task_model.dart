import 'package:cloud_firestore/cloud_firestore.dart';

enum TaskCategory { urgent, progress, done, info }

class TaskModel {
  final String id;
  final String judul;
  final String mataKuliah;
  final String deskripsi;
  final DateTime deadline;
  final TaskCategory kategori;
  final bool selesai;
  final double progress;
  final String ownerId;
  final DateTime createdAt;

  TaskModel({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.deskripsi,
    required this.deadline,
    required this.kategori,
    required this.ownerId,
    this.selesai = false,
    this.progress = 0.0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TaskModel.fromMap(String id, Map<String, dynamic> map) {
    return TaskModel(
      id: id,
      judul: map['judul'] ?? '',
      mataKuliah: map['mataKuliah'] ?? '',
      deskripsi: map['deskripsi'] ?? '',
      deadline: (map['deadline'] as Timestamp).toDate(),
      kategori: TaskCategory.values[map['kategori'] ?? 3],
      selesai: map['selesai'] ?? false,
      progress: (map['progress'] ?? 0.0).toDouble(),
      ownerId: map['ownerId'] ?? '',
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'judul': judul,
      'mataKuliah': mataKuliah,
      'deskripsi': deskripsi,
      'deadline': Timestamp.fromDate(deadline),
      'kategori': kategori.index,
      'selesai': selesai,
      'progress': progress,
      'ownerId': ownerId,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  TaskModel copyWith({
    String? judul,
    String? mataKuliah,
    String? deskripsi,
    DateTime? deadline,
    TaskCategory? kategori,
    bool? selesai,
    double? progress,
  }) {
    return TaskModel(
      id: id,
      judul: judul ?? this.judul,
      mataKuliah: mataKuliah ?? this.mataKuliah,
      deskripsi: deskripsi ?? this.deskripsi,
      deadline: deadline ?? this.deadline,
      kategori: kategori ?? this.kategori,
      ownerId: ownerId,
      selesai: selesai ?? this.selesai,
      progress: progress ?? this.progress,
      createdAt: createdAt,
    );
  }
}
