import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/task_service.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/task_card.dart';
import 'add_edit_task_screen.dart';
import 'calendar_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'task_detail_screen.dart';
import 'add_schedule_screen.dart';

/// "Dashboard Home" - ringkasan tugas hari ini + list tugas berjalan
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;
  final TaskService _taskService = TaskService();
  final AuthService _authService = AuthService();
  final String _uid = FirebaseAuth.instance.currentUser?.uid ?? '';
  String _namaPanggilan = '...';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final profile = await _authService.getUserProfile(_uid);
    if (mounted) {
      setState(() => _namaPanggilan = profile?.nama.isNotEmpty == true
          ? profile!.nama
          : 'Mahasiswa');
    }
  }

  void _onNavTap(int i) {
    if (i == 1) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const CalendarScreen()));
    } else if (i == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
    } else {
      setState(() => _navIndex = i);
    }
  }

  void _showAddOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const Text(
                  'Mau tambah apa?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 20),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.assignment_outlined, color: Colors.white),
                  ),
                  title: const Text('Tambah Tugas', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Catat tugas dan deadline', style: TextStyle(fontSize: 12)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
                    );
                  },
                ),
                const SizedBox(height: 8),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.school_outlined, color: Colors.white),
                  ),
                  title: const Text('Tambah Jadwal Kuliah', style: TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: const Text('Atur jadwal dan pengingat kelas', style: TextStyle(fontSize: 12)),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddScheduleScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<List<TaskModel>>(
          stream: _taskService.getTasks(_uid),
          builder: (context, snapshot) {
            final tasks = snapshot.data ?? [];
            final belumSelesai = tasks.where((t) => !t.selesai).toList();
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _buildHeader(context, belumSelesai.length)),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: snapshot.connectionState == ConnectionState.waiting
                      ? const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 60),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  )
                      : SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, i) {
                        final task = belumSelesai[i];
                        return TaskCard(
                          task: task,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => TaskDetailScreen(task: task)),
                          ),
                          onToggleSelesai: (v) =>
                              _taskService.toggleSelesai(task.id, v ?? false),
                        );
                      },
                      childCount: belumSelesai.length,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _navIndex,
        onTap: _onNavTap,
        onAddTap: () => _showAddOptions(context),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int jumlahBelumSelesai) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 30), // Padding bawah diperbesar
      decoration: const BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32), // Lengkungan diperbesar sedikit
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Hai! $_namaPanggilan',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 18)), // Font diperbesar
              StreamBuilder<List<TaskModel>>(
                stream: _taskService.getTasks(_uid),
                builder: (context, snapshot) {
                  final belumSelesai =
                      (snapshot.data ?? []).where((t) => !t.selesai).length;
                  return GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 28), // Ikon lonceng diperbesar
                        if (belumSelesai > 0)
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: const BoxDecoration(
                                color: AppColors.badgeRed,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24), // Jarak ke kotak putih diperbesar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24), // Padding dalam kotak diperbesar
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Yuk selesaikan tugas hari ini!',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), // Font diperbesar
                      const SizedBox(height: 8), // Jarak antar teks diperbesar
                      Text('$jumlahBelumSelesai tugas belum selesai',
                          style: const TextStyle(color: AppColors.textGrey, fontSize: 14)), // Font diperbesar
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CalendarScreen()),
                  ),
                  child: const CircleAvatar(
                    radius: 24, // Lingkaran tombol panah diperbesar
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.arrow_forward, color: Colors.white, size: 24), // Panah diperbesar
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}