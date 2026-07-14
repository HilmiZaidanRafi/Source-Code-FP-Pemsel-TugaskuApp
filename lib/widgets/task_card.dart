import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../theme/app_theme.dart';
import 'task_badge.dart';

/// Card tugas yang dipakai di Dashboard & List Tugas (list dengan checkbox
/// bulat warna-warni seperti di desain "List Tugas Perm...")
class TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final ValueChanged<bool?> onToggleSelesai;

  const TaskCard({
    super.key,
    required this.task,
    required this.onTap,
    required this.onToggleSelesai,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('HH:mm, dd-MM-yyyy').format(task.deadline);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: Checkbox(
          value: task.selesai,
          activeColor: AppColors.badgeGreen,
          shape: const CircleBorder(),
          onChanged: onToggleSelesai,
        ),
        title: Text(
          task.judul,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: task.selesai ? TextDecoration.lineThrough : null,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Text(
          '${task.mataKuliah} • $dateStr',
          style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
        ),
        trailing: TaskBadge(
          kategori: task.kategori,
          label: task.selesai ? 'Selesai' : _labelFor(task.kategori),
        ),
      ),
    );
  }

  String _labelFor(TaskCategory c) {
    switch (c) {
      case TaskCategory.urgent:
        return 'Urgent';
      case TaskCategory.progress:
        return 'Progress';
      case TaskCategory.done:
        return 'Selesai';
      case TaskCategory.info:
        return 'Info';
    }
  }
}
