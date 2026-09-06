// ignore_for_file: prefer_initializing_formals

import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationRemoteDataSource {
  final FirebaseMessaging _firebaseMessaging;

  NotificationRemoteDataSource({required FirebaseMessaging firebaseMessaging})
    : _firebaseMessaging = firebaseMessaging;

  Future<void> requestPermission() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<String?> getToken() async {
    final token = await _firebaseMessaging.getToken();
    return token;
  }

  Stream<RemoteMessage> get onMessage {
    return FirebaseMessaging.onMessage;
  }

  void listenToForegroundMessages(
    Future<void> Function(RemoteMessage message) onMessageReceived,
  ) {
    FirebaseMessaging.onMessage.listen(onMessageReceived);
  }
}
