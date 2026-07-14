import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/task_model.dart';
import '../models/schedule_model.dart';
import '../services/task_service.dart';
import '../services/schedule_service.dart';
import '../theme/app_theme.dart';
import '../widgets/task_card.dart';
import '../widgets/schedule_card.dart';
import 'task_detail_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;

  final TaskService _taskService = TaskService();
  final ScheduleService _scheduleService = ScheduleService();
  final String _uid = FirebaseAuth.instance.currentUser?.uid ?? '';

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
  }

  // Konversi angka hari dari DateTime menjadi string bahasa Indonesia
  String _getNamaHari(int weekday) {
    switch (weekday) {
      case 1: return 'Senin';
      case 2: return 'Selasa';
      case 3: return 'Rabu';
      case 4: return 'Kamis';
      case 5: return 'Jumat';
      case 6: return 'Sabtu';
      case 7: return 'Minggu';
      default: return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalender')),
      // Menggunakan 2 StreamBuilder bersarang agar mendapat data Tugas & Jadwal sekaligus
      body: StreamBuilder<List<TaskModel>>(
        stream: _taskService.getTasks(_uid),
        builder: (context, taskSnapshot) {
          return StreamBuilder<List<ScheduleModel>>(
            stream: _scheduleService.getSchedules(_uid),
            builder: (context, scheduleSnapshot) {

              final tasks = taskSnapshot.data ?? [];
              final schedules = scheduleSnapshot.data ?? [];

              // 1. Filter Tugas berdasarkan Tanggal Spesifik
              List<TaskModel> tasksForDay(DateTime day) => tasks
                  .where((t) => t.deadline.year == day.year && t.deadline.month == day.month && t.deadline.day == day.day)
                  .toList();

              // 2. Filter Jadwal berdasarkan Hari (Senin, Selasa, dll)
              List<ScheduleModel> schedulesForDay(DateTime day) {
                String namaHari = _getNamaHari(day.weekday);
                return schedules.where((s) => s.hari == namaHari).toList();
              }

              // Ambil data untuk hari yang sedang diklik
              final currentDay = _selectedDay ?? DateTime.now();
              final selectedTasks = tasksForDay(currentDay);
              final selectedSchedules = schedulesForDay(currentDay);

              // 3. Gabungkan keduanya dalam 1 list (Jadwal Kelas tampil di atas, Tugas di bawah)
              final combinedList = [...selectedSchedules, ...selectedTasks];

              return Column(
                children: [
                  TableCalendar(
                    firstDay: DateTime.utc(2020, 1, 1),
                    lastDay: DateTime.utc(2035, 12, 31),
                    focusedDay: _focusedDay,
                    calendarFormat: _calendarFormat,
                    onFormatChanged: (format) => setState(() => _calendarFormat = format),
                    selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                    eventLoader: tasksForDay, // Titik (marker) kalender hanya dari Tugas
                    calendarStyle: const CalendarStyle(
                      selectedDecoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                      todayDecoration: BoxDecoration(color: AppColors.badgeBlue, shape: BoxShape.circle),
                      markerDecoration: BoxDecoration(color: AppColors.badgeRed, shape: BoxShape.circle),
                    ),
                    onDaySelected: (selected, focused) {
                      setState(() {
                        _selectedDay = selected;
                        _focusedDay = focused;
                      });
                    },
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: combinedList.isEmpty
                        ? const Center(child: Text('Tidak ada jadwal atau tugas', style: TextStyle(color: Colors.grey)))
                        : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: combinedList.length,
                      itemBuilder: (context, i) {
                        final item = combinedList[i];

                        // Jika item ini adalah Jadwal Kuliah, pakai ScheduleCard
                        if (item is ScheduleModel) {
                          return ScheduleCard(schedule: item);
                        }

                        // Jika item ini adalah Tugas, pakai TaskCard lama
                        else if (item is TaskModel) {
                          return TaskCard(
                            task: item,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => TaskDetailScreen(task: item)),
                            ),
                            onToggleSelesai: (v) => _taskService.toggleSelesai(item.id, v ?? false),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}