import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../theme/app_theme.dart';

/// Badge warna kecil untuk status/kategori tugas (merah/kuning/hijau/biru)
class TaskBadge extends StatelessWidget {
  final TaskCategory kategori;
  final String label;

  const TaskBadge({super.key, required this.kategori, required this.label});

  Color get _color {
    switch (kategori) {
      case TaskCategory.urgent:
        return AppColors.badgeRed;
      case TaskCategory.progress:
        return AppColors.badgeYellow;
      case TaskCategory.done:
        return AppColors.badgeGreen;
      case TaskCategory.info:
        return AppColors.badgeBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
