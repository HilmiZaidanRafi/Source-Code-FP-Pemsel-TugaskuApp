import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Menangani notifikasi lokal (pengingat 30 menit / H-1 sebelum deadline)
/// serta push notification via Firebase Cloud Messaging.
class NotificationService {
  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<void> init() async {
    // Minta izin notifikasi (sesuai screen "Aktifkan Notifikasi")
    await _fcm.requestPermission(alert: true, badge: true, sound: true);

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _local.initialize(initSettings);
  }

  Future<void> scheduleTaskReminder({
    required int id,
    required String judul,
    required DateTime deadline,
  }) async {
    // Implementasi penjadwalan notifikasi lokal H-1 & 30 menit sebelum deadline
    // menggunakan flutter_local_notifications zonedSchedule.
    // (Detail timezone setup ada di README project)
  }

  Future<String?> getFcmToken() => _fcm.getToken();
}
