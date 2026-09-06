import 'package:food_app/features/notifications/domain/repositories/notification_repository.dart';

class RequestNotificationPermissionUseCase {
  final NotificationRepository repository;

  RequestNotificationPermissionUseCase({required this.repository});

  Future<void> call() async {
    await repository.requestPermission();
  }
}
