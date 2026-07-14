import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';

/// Menangani semua proses autentikasi & profil user ke Firebase.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Registrasi akun baru dengan email & password
  Future<User?> register({
    required String email,
    required String password,
    required String namaLengkap,
    required String prodi,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = cred.user;
    if (user != null) {
      final profile = UserModel(
        uid: user.uid,
        nama: namaLengkap.split(' ').first,
        namaLengkap: namaLengkap,
        email: email,
        prodi: prodi,
      );
      await _db.collection('users').doc(user.uid).set(profile.toMap());
    }
    return user;
  }

  /// Login dengan email & password
  Future<User?> login({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return cred.user;
  }

  /// Simpan/lengkapi data profil saat proses "SetUp awal"
  Future<void> saveInitialProfile({
    required String uid,
    required String namaLengkap,
    required String prodi,
  }) async {
    await _db.collection('users').doc(uid).set({
      'namaLengkap': namaLengkap,
      'nama': namaLengkap.split(' ').first,
      'prodi': prodi,
    }, SetOptions(merge: true));
  }

  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromMap(uid, doc.data()!);
  }

  Future<void> logout() => _auth.signOut();

  /// Ganti password: re-autentikasi dulu dengan password lama, baru update
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final user = _auth.currentUser;
    if (user == null || user.email == null) {
      throw Exception('User tidak ditemukan');
    }
    final cred = EmailAuthProvider.credential(
      email: user.email!,
      password: oldPassword,
    );
    await user.reauthenticateWithCredential(cred);
    await user.updatePassword(newPassword);
  }
}
