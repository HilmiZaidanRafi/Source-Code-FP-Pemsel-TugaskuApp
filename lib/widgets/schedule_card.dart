import 'package:flutter/material.dart';
import '../models/schedule_model.dart';
import '../theme/app_theme.dart';

class ScheduleCard extends StatelessWidget {
  final ScheduleModel schedule;

  const ScheduleCard({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      // Warna background dibedakan agar tidak tertukar dengan Tugas
      color: Colors.blue.shade50,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: const CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Icon(Icons.school_rounded, color: Colors.white, size: 22),
        ),
        title: Text(
          schedule.mataKuliah,
          style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textDark),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              const Icon(Icons.access_time_filled, size: 14, color: AppColors.primary),
              const SizedBox(width: 4),
              Text(
                schedule.waktu,
                style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primary),
              ),
              if (schedule.ruangan.isNotEmpty) ...[
                const SizedBox(width: 8),
                const Icon(Icons.room, size: 14, color: AppColors.textGrey),
                const SizedBox(width: 4),
                Text(
                  schedule.ruangan,
                  style: const TextStyle(color: AppColors.textGrey),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}