import 'package:firebase_messaging/firebase_messaging.dart';

abstract class NotificationRepository {
  Future<void> requestPermission();

  Future<String?> getToken();

  Stream<RemoteMessage> get onMessage;
}
