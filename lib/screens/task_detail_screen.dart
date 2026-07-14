import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';
import '../theme/app_theme.dart';
import '../widgets/task_badge.dart';
import 'add_edit_task_screen.dart';

/// "Detail Tugas" - lihat detail lengkap 1 tugas + tombol Edit Tugas
class TaskDetailScreen extends StatelessWidget {
  final TaskModel task;
  const TaskDetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final taskService = TaskService();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tugas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              await taskService.deleteTask(task.id);
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(task.mataKuliah,
                      style: const TextStyle(color: AppColors.textGrey)),
                ),
                TaskBadge(kategori: task.kategori, label: task.selesai ? 'Selesai' : 'Aktif'),
              ],
            ),
            const SizedBox(height: 6),
            Text(task.judul,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _infoTile(Icons.calendar_today_outlined, 'Deadline',
                DateFormat('dd MMMM yyyy, HH:mm').format(task.deadline)),
            const SizedBox(height: 14),
            _infoTile(Icons.description_outlined, 'Deskripsi', task.deskripsi),
            const SizedBox(height: 20),
            Text('Progress', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            LinearPercentIndicator(
              percent: task.progress.clamp(0.0, 1.0),
              lineHeight: 10,
              barRadius: const Radius.circular(8),
              progressColor: AppColors.primary,
              backgroundColor: const Color(0xFFE4E4EF),
              animation: true,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddEditTaskScreen(existingTask: task)),
              ),
              child: const Text('Edit Tugas'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}
