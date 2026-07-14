import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // <-- Tambahkan import Firestore
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/notification_permission_screen.dart'; // <-- Tambahkan import
import 'screens/profile_setup_screen.dart'; // <-- Tambahkan import
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
  } catch (e) {
    debugPrint('Firebase error: $e');
  }
  runApp(const TugasKuApp());
}

class TugasKuApp extends StatelessWidget {
  const TugasKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TugasKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const _AuthGate(),
    );
  }
}

class _AuthGate extends StatefulWidget {
  const _AuthGate();

  @override
  State<_AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<_AuthGate> {
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    // KODE SIGNOUT SAYA HAPUS agar pengguna tidak terus-terusan ter-logout saat buka app
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showSplash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showSplash) return const SplashScreen();

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        // JIKA PENGGUNA SUDAH LOGIN
        if (snapshot.hasData) {
          return FutureBuilder<DocumentSnapshot>(
            // Cek dokumen user di Firestore berdasarkan UID
            future: FirebaseFirestore.instance.collection('users').doc(snapshot.data!.uid).get(),
            builder: (context, profileSnapshot) {
              if (profileSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(body: Center(child: CircularProgressIndicator()));
              }

              // Cek apakah data user ada DAN punya isi 'namaPanggilan'
              if (profileSnapshot.hasData && profileSnapshot.data!.exists) {
                var data = profileSnapshot.data!.data() as Map<String, dynamic>?;
                if (data != null && data.containsKey('namaPanggilan') && data['namaPanggilan'].toString().isNotEmpty) {
                  return const DashboardScreen(); // Profil Lengkap -> Dashboard
                }
              }

              // Jika data tidak ada atau namaPanggilan kosong -> Setup Profil
              return const ProfileSetupScreen();
            },
          );
        }

        // JIKA PENGGUNA BELUM LOGIN -> Arahkan ke Notifikasi Izin
        return const NotificationPermissionScreen();
      },
    );
  }
}