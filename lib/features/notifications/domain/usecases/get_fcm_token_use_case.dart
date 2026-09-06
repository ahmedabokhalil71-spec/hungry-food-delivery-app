import 'package:food_app/features/notifications/domain/repositories/notification_repository.dart';

class GetFcmTokenUseCase {
  final NotificationRepository repository;

  GetFcmTokenUseCase({required this.repository});

  Future<String?> call() async {
    return await repository.getToken();
  }
}
