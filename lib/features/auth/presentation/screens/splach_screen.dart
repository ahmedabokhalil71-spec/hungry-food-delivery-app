import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/features/auth/presentation/controller/auth_bloc.dart';
import 'package:food_app/features/auth/presentation/controller/auth_event.dart';
import 'package:food_app/features/auth/presentation/controller/auth_state.dart';

import 'package:food_app/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:food_app/features/notifications/presentation/bloc/notification_event.dart';
import 'package:food_app/features/notifications/presentation/bloc/notification_state.dart';

import 'package:food_app/features/home/presentation/screen/main_screen.dart';
import 'login_screen.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthBloc>()..add(CheckAuthStatusEvent()),
        ),

        BlocProvider(
          create: (_) =>
              sl<NotificationBloc>()..add(RequestNotificationPermissionEvent()),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          // ============================================================
          // Auth
          // ============================================================
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              switch (state) {
                case AuthAuthenticated():
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainScreen()),
                  );

                case AuthUnauthenticated():
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                  );

                case AuthFailure():
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()),
                  );

                default:
                  break;
              }
            },
          ),

          // ============================================================
          // Notification
          // ============================================================
          BlocListener<NotificationBloc, NotificationState>(
            listener: (context, state) {
              if (state is NotificationPermissionGranted) {
                context.read<NotificationBloc>().add(GetFcmTokenEvent());
              }
              if (state is NotificationTokenLoaded) {
                debugPrint('========================================');
                debugPrint('FCM TOKEN:');
                debugPrint(state.token);
                debugPrint('========================================');
              }

              if (state is NotificationFailure) {}
            },
          ),
        ],
        child: Scaffold(
          body: Image.asset(
            "assets/image/Splash screen (1).png",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
    );
  }
}
