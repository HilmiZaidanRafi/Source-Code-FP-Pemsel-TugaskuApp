import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';

/// "SetUp awal" - lengkapi data diri mahasiswa sebelum masuk dashboard
class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _namaLengkapCtrl = TextEditingController();
  final _namaCtrl = TextEditingController();
  final _prodiCtrl = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;

  Future<void> _submit() async {
    setState(() => _loading = true);
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null) {
        await _auth.saveInitialProfile(
          uid: uid,
          namaLengkap: _namaLengkapCtrl.text.trim(),
          prodi: _prodiCtrl.text.trim(),
        );
      }
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Halo!!!',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              const SizedBox(height: 6),
              const Text(
                'Sebelum mulai, isi data dirimu dengan benar',
                style: TextStyle(color: AppColors.textGrey),
              ),
              const SizedBox(height: 28),
              const Text('Nama Panggilan'),
              const SizedBox(height: 6),
              TextField(controller: _namaCtrl),
              const SizedBox(height: 16),
              const Text('Nama Lengkap'),
              const SizedBox(height: 6),
              TextField(controller: _namaLengkapCtrl),
              const SizedBox(height: 16),
              const Text('Prodi'),
              const SizedBox(height: 6),
              TextField(controller: _prodiCtrl),
              const Spacer(),
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Text('Mulai Sekarang'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
