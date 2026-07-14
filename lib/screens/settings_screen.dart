import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _reminderAktif = true;
  bool _notifJadwal = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Pengaturan',
            style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        children: [
          _sectionTitle('Notifikasi'),
          _buildSwitchItem(
            title: 'Pengingat deadline tugas',
            subtitle: '30 menit sebelum deadline',
            value: _reminderAktif,
            onChanged: (v) => setState(() => _reminderAktif = v),
          ),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          _buildSwitchItem(
            title: 'Notifikasi jadwal kuliah',
            subtitle: '1 hari sebelum kelas dimulai', // Disesuaikan dengan rencana kita
            value: _notifJadwal,
            onChanged: (v) => setState(() => _notifJadwal = v),
          ),

          const SizedBox(height: 30),
          _sectionTitle('Lainnya'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.lock_outline, color: AppColors.textDark, size: 20),
            ),
            title: const Text('Ubah Password', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
            trailing: const Icon(Icons.chevron_right, size: 22, color: AppColors.textGrey),
            onTap: () => _showChangePasswordDialog(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchItem({required String title, required String subtitle, required bool value, required Function(bool) onChanged}) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      activeColor: AppColors.primary,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark, fontSize: 15)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
      value: value,
      onChanged: onChanged,
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textGrey, fontSize: 13),
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    // ... [Kode logika Ubah Password dibiarkan sama persis seperti aslinya agar aman]
    final oldCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    bool loading = false;
    String? error;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Ubah Password', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: oldCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password Lama'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: newCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password Baru'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: confirmCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Konfirmasi Password Baru'),
              ),
              if (error != null) ...[
                const SizedBox(height: 8),
                Text(error!, style: const TextStyle(color: Colors.red, fontSize: 12)),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal', style: TextStyle(color: AppColors.textGrey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: loading
                  ? null
                  : () async {
                if (newCtrl.text != confirmCtrl.text) {
                  setDialogState(() => error = 'Password baru tidak cocok');
                  return;
                }
                if (newCtrl.text.length < 6) {
                  setDialogState(() => error = 'Password minimal 6 karakter');
                  return;
                }
                setDialogState(() {
                  loading = true;
                  error = null;
                });
                try {
                  await AuthService().changePassword(
                    oldPassword: oldCtrl.text,
                    newPassword: newCtrl.text,
                  );
                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Password berhasil diubah')),
                    );
                  }
                } catch (e) {
                  setDialogState(() {
                    loading = false;
                    error = 'Password lama salah atau terjadi kesalahan';
                  });
                }
              },
              child: loading
                  ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Simpan', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}