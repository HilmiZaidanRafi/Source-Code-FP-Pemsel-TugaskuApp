import 'package:fl_chart/fl_chart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';
import '../theme/app_theme.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskService = TaskService();
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Latar abu-abu sangat muda agar kartu putih terlihat
      appBar: AppBar(
        title: const Text('Statistik',
            style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        centerTitle: false,
      ),
      body: StreamBuilder<List<TaskModel>>(
        stream: taskService.getTasks(uid),
        builder: (context, snapshot) {
          final tasks = snapshot.data ?? [];
          final total = tasks.length;
          final selesai = tasks.where((t) => t.selesai).length;
          final belumSelesai = total - selesai;
          final progressPercent = total == 0 ? 0 : ((selesai / total) * 100).round();

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row Stats
                Row(
                  children: [
                    _statCard('Total', total, AppColors.badgeBlue),
                    const SizedBox(width: 12),
                    _statCard('Selesai', selesai, AppColors.badgeGreen),
                    const SizedBox(width: 12),
                    _statCard('Berjalan', belumSelesai, AppColors.badgeYellow),
                  ],
                ),

                const SizedBox(height: 32),
                const Text('Progres Tugas', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
                const SizedBox(height: 12),

                // Card Progres Tugas
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
                      ]
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 70,
                        height: 70,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 70,
                              height: 70,
                              child: CircularProgressIndicator(
                                value: total == 0 ? 0 : selesai / total,
                                strokeWidth: 8,
                                backgroundColor: Colors.grey.shade200,
                                color: AppColors.primary,
                              ),
                            ),
                            Text('$progressPercent%', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Text(
                          '$selesai Tugas selesai dari $total tugas',
                          style: const TextStyle(fontSize: 15, color: AppColors.textDark, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                const Text('Proses Mingguan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.textDark)),
                const SizedBox(height: 24),

                // Chart Section
                SizedBox(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      borderData: FlBorderData(show: false),
                      gridData: const FlGridData(show: false),
                      titlesData: FlTitlesData(
                        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (v, meta) {
                              const days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
                              return Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  days[v.toInt() % 7],
                                  style: const TextStyle(fontSize: 12, color: AppColors.textGrey, fontWeight: FontWeight.w500),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      barGroups: List.generate(7, (i) {
                        // Logika dummy chart (sementara agar chart tidak kosong)
                        final val = (selesai > 0 ? (i % 4) + 1 : 0).toDouble();
                        return BarChartGroupData(x: i, barRods: [
                          BarChartRodData(
                              toY: val,
                              color: AppColors.primary,
                              width: 16,
                              borderRadius: BorderRadius.circular(6),
                              backDrawRodData: BackgroundBarChartRodData(
                                show: true,
                                toY: 5, // Batas maksimal bayangan abu-abu di belakang chart
                                color: Colors.grey.shade200,
                              )
                          ),
                        ]);
                      }),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statCard(String label, int value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$value', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textGrey, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}