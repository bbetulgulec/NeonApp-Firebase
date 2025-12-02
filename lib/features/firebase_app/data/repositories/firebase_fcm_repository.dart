import 'dart:convert';

import 'package:firebase_app/features/firebase_app/domain/repositories/fcm_repository.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseFcmRepository extends FcmRepository {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  get http => null;
  @override
  Future<void> saveToken(String userID) async {
    final token = await messaging.getToken();

    if (token != null) {
      await http.post(
        Uri.parse("https://yourapi.com/api/saveToken"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"userID": userID, "token": token}),
      );
    }
  }
}
