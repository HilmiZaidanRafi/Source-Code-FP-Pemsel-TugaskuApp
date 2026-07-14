import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';
import '../theme/app_theme.dart';

class AddEditTaskScreen extends StatefulWidget {
  final TaskModel? existingTask;
  const AddEditTaskScreen({super.key, this.existingTask});

  @override
  State<AddEditTaskScreen> createState() => _AddEditTaskScreenState();
}

class _AddEditTaskScreenState extends State<AddEditTaskScreen> {
  late final TextEditingController _judulCtrl;
  late final TextEditingController _mataKuliahCtrl;
  late final TextEditingController _deskripsiCtrl;
  DateTime? _deadline;
  TaskCategory _kategori = TaskCategory.info;
  final TaskService _taskService = TaskService();
  bool _saving = false;

  bool get isEdit => widget.existingTask != null;

  @override
  void initState() {
    super.initState();
    final t = widget.existingTask;
    _judulCtrl = TextEditingController(text: t?.judul ?? '');
    _mataKuliahCtrl = TextEditingController(text: t?.mataKuliah ?? '');
    _deskripsiCtrl = TextEditingController(text: t?.deskripsi ?? '');
    _deadline = t?.deadline;
    _kategori = t?.kategori ?? TaskCategory.info;
  }

  Future<void> _pickDeadline() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_deadline ?? DateTime.now()),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );
    if (time == null) return;
    setState(() {
      _deadline = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    });
  }

  Future<void> _save() async {
    if (_judulCtrl.text.trim().isEmpty || _deadline == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Judul dan deadline wajib diisi')),
      );
      return;
    }
    setState(() => _saving = true);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    try {
      if (isEdit) {
        final updated = widget.existingTask!.copyWith(
          judul: _judulCtrl.text.trim(),
          mataKuliah: _mataKuliahCtrl.text.trim(),
          deskripsi: _deskripsiCtrl.text.trim(),
          deadline: _deadline,
          kategori: _kategori,
        );
        await _taskService.updateTask(updated);
      } else {
        final newTask = TaskModel(
          id: '',
          judul: _judulCtrl.text.trim(),
          mataKuliah: _mataKuliahCtrl.text.trim(),
          deskripsi: _deskripsiCtrl.text.trim(),
          deadline: _deadline!,
          kategori: _kategori,
          ownerId: uid,
        );
        await _taskService.addTask(newTask);
      }
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // Desain border untuk semua input
  InputDecoration _inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Tugas' : 'Tambah Tugas',
            style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Judul Tugas', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 8),
            TextField(
              controller: _judulCtrl,
              decoration: _inputStyle('Masukan Judul Tugas'),
            ),
            const SizedBox(height: 20),

            const Text('Mata Kuliah', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 8),
            TextField(
              controller: _mataKuliahCtrl,
              decoration: _inputStyle('Pilih Matakuliah'),
            ),
            const SizedBox(height: 20),

            const Text('Deadline', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 8),
            InkWell(
              onTap: _pickDeadline,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _deadline == null ? 'Pilih Tanggal' : DateFormat('dd MMM yyyy, HH:mm').format(_deadline!),
                      style: TextStyle(
                        color: _deadline == null ? AppColors.textGrey : AppColors.textDark,
                        fontSize: 14,
                      ),
                    ),
                    const Icon(Icons.calendar_today_outlined, color: AppColors.primary, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text('Prioritas', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                _kategoriChip('Merah', TaskCategory.urgent, AppColors.badgeRed),
                _kategoriChip('Kuning', TaskCategory.progress, AppColors.badgeYellow),
                _kategoriChip('Hijau', TaskCategory.done, AppColors.badgeGreen),
                _kategoriChip('Biru', TaskCategory.info, AppColors.badgeBlue),
              ],
            ),
            const SizedBox(height: 20),

            const Text('Deskripsi Tugas', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 8),
            TextField(
              controller: _deskripsiCtrl,
              maxLines: 5,
              decoration: _inputStyle('Tulis Deskripsi Tugas'),
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text('Simpan Tugas', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kategoriChip(String label, TaskCategory value, Color color) {
    final selected = _kategori == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      selectedColor: color,
      backgroundColor: Colors.white,
      side: BorderSide(color: selected ? color : Colors.grey.shade300),
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textDark,
        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        fontSize: 13,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onSelected: (_) => setState(() => _kategori = value),
    );
  }
}