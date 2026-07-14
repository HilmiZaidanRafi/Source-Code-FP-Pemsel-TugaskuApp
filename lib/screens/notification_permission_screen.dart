import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart'; // <-- Ubah import ke LoginScreen

/// "Aktifkan Notifikasi" - minta izin notifikasi sebelum login
class NotificationPermissionScreen extends StatelessWidget {
  const NotificationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_active_rounded,
                    size: 70, color: AppColors.primary),
              ),
              const SizedBox(height: 32),
              const Text(
                'Aktifkan Pengingat',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark),
              ),
              const SizedBox(height: 8),
              const Text(
                'Aplikasi akan mengingatkan anda\nsebelum deadline tugas',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textGrey),
              ),
              const SizedBox(height: 24),
              const _InfoRow(
                icon: Icons.timer_outlined,
                text: 'Pengingat 30 menit sebelum deadline',
              ),
              const SizedBox(height: 10),
              const _InfoRow(
                icon: Icons.event_note_outlined,
                text: 'Notifikasi Jadwal Kuliah',
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () async {
                  await NotificationService().init();
                  if (context.mounted) {
                    // Arahkan ke halaman Login
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  }
                },
                child: const Text('Mulai Sekarang'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  // Arahkan ke halaman Login
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ),
                child: const Text('Nanti Saja'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
      ],
    );
  }
}