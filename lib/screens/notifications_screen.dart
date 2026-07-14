import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';
import '../theme/app_theme.dart';

/// "Notifikasi" - daftar reminder tugas yang sudah/belum dibaca
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskService = TaskService();
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi')),
      body: StreamBuilder<List<TaskModel>>(
        stream: taskService.getTasks(uid),
        builder: (context, snapshot) {
          final tasks = (snapshot.data ?? [])
              .where((t) => !t.selesai && t.deadline.isAfter(DateTime.now()))
              .toList();
          if (tasks.isEmpty) {
            return const Center(child: Text('Belum ada notifikasi'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final t = tasks[i];
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: AppColors.badgeBlue,
                      child: Icon(Icons.notifications, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Deadline Tugas: ${t.judul}',
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                            'Jadwal Kuliah Hari Ini • '
                            '${DateFormat('dd MMM, HH:mm').format(t.deadline)}',
                            style: const TextStyle(fontSize: 12, color: AppColors.textGrey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
