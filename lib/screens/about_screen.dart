import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// "Teantang Aplikasi" - halaman about app TugasKu
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.school_rounded, color: Colors.white, size: 56),
            ),
            const SizedBox(height: 20),
            const Text('TugasKu', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text('Versi 1.0.0', style: TextStyle(color: AppColors.textGrey)),
            const SizedBox(height: 20),
            const Text(
              'Aplikasi Pengingat dan manajemen Tugas Kuliah untuk membantu mahasiswa produktif dan terorganisir.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textGrey),
            ),
          ],
        ),
      ),
    );
  }
}
