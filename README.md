<<<<<<< HEAD
# TugasKu — Aplikasi Manajemen Tugas Kuliah (Flutter + Firebase)
LINK DEMO FINAL PROJECT PEMROGRAMAN SELULER KELOMPOK 2:
https://drive.google.com/file/d/1xb6r3frf1LIpaB5brzCuLI3FH1dXimDz/view?usp=drive_link

LINK BUILD.APK RELEASE:
https://drive.google.com/file/d/1surECaonM_QFF0tEGnmPLYuiXSiiWzqS/view?usp=sharing

Project ini adalah implementasi dari desain yang sudah kamu buat:
splash screen, onboarding, izin notifikasi, setup profil, dashboard,
list tugas, kalender, detail tugas, notifikasi, statistik, profile,
tentang aplikasi, tambah/edit tugas.

## 1. Struktur Project

```
lib/
 ├─ main.dart                     # entry point + auth gate
 ├─ firebase_options.dart         # config Firebase (WAJIB di-generate ulang)
 ├─ theme/app_theme.dart          # warna & style (ungu #6C63FF sesuai desain)
 ├─ models/
 │   ├─ task_model.dart
 │   └─ user_model.dart
 ├─ services/
 │   ├─ auth_service.dart         # Firebase Auth
 │   ├─ task_service.dart         # Firestore CRUD tugas
 │   └─ notification_service.dart # FCM + local notification
 ├─ widgets/
 │   ├─ bottom_nav_bar.dart
 │   ├─ task_badge.dart
 │   └─ task_card.dart
 └─ screens/
     ├─ splash_screen.dart
     ├─ onboarding_screen.dart
     ├─ notification_permission_screen.dart
     ├─ profile_setup_screen.dart
     ├─ login_screen.dart / register_screen.dart
     ├─ dashboard_screen.dart
     ├─ calendar_screen.dart
     ├─ task_detail_screen.dart
     ├─ add_edit_task_screen.dart
     ├─ notifications_screen.dart
     ├─ statistics_screen.dart
     ├─ profile_screen.dart
     └─ about_screen.dart
```

## 2. Setup Environment (di komputer kamu)

1. Install Flutter SDK (stable channel): https://docs.flutter.dev/get-started/install
2. Cek instalasi:
   ```
   flutter doctor
   ```
3. Extract project ini, lalu masuk ke foldernya:
   ```
   cd tugasku_app
   flutter pub get
   ```

## 3. Setup Firebase (WAJIB sebelum aplikasi bisa jalan)

1. Buat project baru di https://console.firebase.google.com
2. Aktifkan layanan berikut di project Firebase:
   - **Authentication** → Sign-in method → aktifkan "Email/Password"
   - **Firestore Database** → buat database (mode production)
   - **Cloud Messaging** (untuk push notification)
3. Install FlutterFire CLI (sekali saja):
   ```
   dart pub global activate flutterfire_cli
   ```
4. Login ke akun Firebase kamu, lalu jalankan di root project:
   ```
   firebase login
   flutterfire configure
   ```
   Pilih project Firebase yang barusan dibuat, pilih platform (Android/iOS).
   Perintah ini akan otomatis menimpa file `lib/firebase_options.dart`
   dan menambahkan `google-services.json` / `GoogleService-Info.plist`.
5. Deploy Firestore security rules yang sudah disiapkan (`firestore.rules`):
   ```
   firebase deploy --only firestore:rules
   ```

## 4. Struktur Data Firestore

**Collection `users/{uid}`**
```
nama, namaLengkap, email, prodi, semester, fotoUrl
```

**Collection `tasks/{taskId}`**
```
judul, mataKuliah, deskripsi, deadline (Timestamp),
kategori (0=urgent/merah, 1=progress/kuning, 2=done/hijau, 3=info/biru),
selesai (bool), progress (0.0-1.0), ownerId (uid pemilik), createdAt
```

## 5. Menjalankan Aplikasi

```
flutter run
```

Alur aplikasi:
`Splash → (belum login) Login/Daftar → Izin Notifikasi → Setup Profil
→ Dashboard → Kalender / Tambah Tugas / Profile → Statistik / Tentang Aplikasi`

## 6. Yang Masih Perlu Kamu Lengkapi

- **Push notification terjadwal**: `notification_service.dart` sudah ada
  kerangkanya, tinggal ditambahkan `flutter_local_notifications` timezone
  scheduling untuk reminder H-1 dan 30 menit sebelum deadline
  (pakai package `timezone` + `flutter_native_timezone`).
- **Upload foto profil**: sudah ada dependency `image_picker` &
  `firebase_storage` di pubspec, tinggal dihubungkan di `profile_screen.dart`.
- **Google Sign-In** (opsional, jika ingin login selain email/password).
- **Ikon & splash native** (opsional): gunakan package
  `flutter_launcher_icons` dan `flutter_native_splash`.

## 7. Warna Sesuai Desain

| Elemen              | Warna     |
|---------------------|-----------|
| Primary (ungu)      | #6C63FF   |
| Badge merah (urgent)| #FF6B6B   |
| Badge kuning        | #FFC24B   |
| Badge hijau (done)  | #4CD07D   |
| Badge biru (info)   | #4C9AFF   |

Semua warna ini didefinisikan di `lib/theme/app_theme.dart` — cukup ubah
di satu tempat kalau ingin menyesuaikan ke desain final.
=======
>>>>>>> fc20bc22e306e21ce76701e719ea292c96633fff
# Source-Code-FP-Pemsel-TugaskuApp
