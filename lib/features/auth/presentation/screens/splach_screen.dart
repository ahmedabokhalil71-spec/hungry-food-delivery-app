import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/features/auth/presentation/controller/auth_bloc.dart';
import 'package:food_app/features/auth/presentation/controller/auth_event.dart';
import 'package:food_app/features/auth/presentation/controller/auth_state.dart';
import 'package:food_app/features/home/presentation/screen/main_screen.dart';
import 'login_screen.dart';

class SplachScreen extends StatelessWidget {
  const SplachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>()..add(CheckAuthStatusEvent()),
      child: BlocListener<AuthBloc, AuthState>(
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
