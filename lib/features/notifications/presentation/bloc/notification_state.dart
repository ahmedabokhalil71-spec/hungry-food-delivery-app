abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationPermissionGranted extends NotificationState {}

class NotificationTokenLoaded extends NotificationState {
  final String token;

  NotificationTokenLoaded({required this.token});
}

class NotificationFailure extends NotificationState {
  final String message;

  NotificationFailure({required this.message});
}
