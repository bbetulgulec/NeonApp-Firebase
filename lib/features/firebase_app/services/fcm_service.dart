import 'package:firebase_messaging/firebase_messaging.dart';

class FcmService {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  get http => null;

  Future<void> initFCM() async {
    // Kullanıcıdan izin iste
    await _requestPermission();

    // Token al
    final token = await messaging.getToken();
    print("FCM Token: $token");

    // Foreground mesajları dinle
    FirebaseMessaging.onMessage.listen((message) {
      print("Foreground message: ${message.notification?.title}");
    });

    // Uygulama bildirime tıklayarak açıldığında
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print("App opened from notification: ${message.notification?.title}");
    });
  }

  Future<void> _requestPermission() async {
    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
    );
    print('User granted permission: ${settings.authorizationStatus}');
  }
}
