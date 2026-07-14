import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';
import 'login_screen.dart';
import 'settings_screen.dart';
import 'statistics_screen.dart';

/// "profile" - info mahasiswa + menu Edit Profile / Pengaturan / Tentang Aplikasi
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: FutureBuilder<UserModel?>(
        future: auth.getUserProfile(uid),
        builder: (context, snapshot) {
          final user = snapshot.data;
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: 48, color: Colors.white),
                ),
                const SizedBox(height: 14),
                Text(user?.namaLengkap ?? '-',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(user?.email ?? '-', style: const TextStyle(color: AppColors.textGrey)),
                const SizedBox(height: 4),
                Text('${user?.prodi ?? '-'}',
                    style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
                const SizedBox(height: 24),
                _menuTile(context, Icons.bar_chart_outlined, 'Statistik',
                    () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const StatisticsScreen()))),
                _menuTile(context, Icons.settings_outlined, 'Pengaturan',
                    () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const SettingsScreen()))),
                _menuTile(context, Icons.info_outline, 'Tentang Aplikasi',
                    () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const AboutScreen()))),
                _menuTile(context, Icons.logout, 'Keluar', () async {
                  await auth.logout();
                  if (context.mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (route) => false,
                    );
                  }
                }, color: Colors.redAccent),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _menuTile(BuildContext context, IconData icon, String label, VoidCallback onTap,
      {Color? color}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: color ?? AppColors.primary),
        title: Text(label, style: TextStyle(color: color)),
        trailing: const Icon(Icons.chevron_right, size: 20),
        onTap: onTap,
      ),
    );
  }
}
