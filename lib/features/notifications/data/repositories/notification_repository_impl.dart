import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:food_app/features/notifications/data/datasources/notification_remote_data_source.dart';
import 'package:food_app/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> requestPermission() async {
    await remoteDataSource.requestPermission();
  }

  @override
  Future<String?> getToken() async {
    return await remoteDataSource.getToken();
  }

  @override
  Stream<RemoteMessage> get onMessage {
    return remoteDataSource.onMessage;
  }
}
