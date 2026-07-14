// File ini di-generate otomatis oleh FlutterFire CLI.
// Jalankan perintah berikut di root project setelah membuat project Firebase:
//
//   dart pub global activate flutterfire_cli
//   flutterfire configure
//
// Perintah itu akan MENGGANTI file ini dengan konfigurasi asli project
// Firebase kamu (apiKey, appId, projectId, dst untuk Android/iOS/Web).
// Placeholder di bawah ini HARUS diganti sebelum aplikasi bisa terhubung
// ke Firebase.

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Jalankan `flutterfire configure` untuk generate opsi Web.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions belum dikonfigurasi untuk platform ini. '
          'Jalankan `flutterfire configure`.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'GANTI_DENGAN_API_KEY_ANDROID',
    appId: 'GANTI_DENGAN_APP_ID_ANDROID',
    messagingSenderId: 'GANTI_DENGAN_SENDER_ID',
    projectId: 'GANTI_DENGAN_PROJECT_ID',
    storageBucket: 'GANTI_DENGAN_PROJECT_ID.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'GANTI_DENGAN_API_KEY_IOS',
    appId: 'GANTI_DENGAN_APP_ID_IOS',
    messagingSenderId: 'GANTI_DENGAN_SENDER_ID',
    projectId: 'GANTI_DENGAN_PROJECT_ID',
    storageBucket: 'GANTI_DENGAN_PROJECT_ID.appspot.com',
    iosBundleId: 'com.contoh.tugasku',
  );
}
