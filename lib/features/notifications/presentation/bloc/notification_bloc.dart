import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/notifications/domain/usecases/get_fcm_token_use_case.dart';
import 'package:food_app/features/notifications/domain/usecases/request_notification_permission_use_case.dart';

import 'notification_event.dart';
import 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final RequestNotificationPermissionUseCase
  requestNotificationPermissionUseCase;

  final GetFcmTokenUseCase getFcmTokenUseCase;

  NotificationBloc({
    required this.requestNotificationPermissionUseCase,
    required this.getFcmTokenUseCase,
  }) : super(NotificationInitial()) {
    on<RequestNotificationPermissionEvent>(_onRequestNotificationPermission);

    on<GetFcmTokenEvent>(_onGetFcmToken);
  }

  Future<void> _onRequestNotificationPermission(
    RequestNotificationPermissionEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      emit(NotificationLoading());

      await requestNotificationPermissionUseCase();

      emit(NotificationPermissionGranted());
    } catch (e) {
      emit(NotificationFailure(message: e.toString()));
    }
  }

  Future<void> _onGetFcmToken(
    GetFcmTokenEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      emit(NotificationLoading());
      final token = await getFcmTokenUseCase();
      if (token == null || token.isEmpty) {
        emit(NotificationFailure(message: 'FCM Token is null or empty'));
        return;
      }

      emit(NotificationTokenLoaded(token: token));
    } catch (e) {
      debugPrint('FCM Token Error: $e');

      emit(NotificationFailure(message: e.toString()));
    }
  }
}
