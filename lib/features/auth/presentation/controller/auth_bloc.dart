import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:food_app/features/auth/domain/usecases/login_use_case.dart';
import 'package:food_app/features/auth/domain/usecases/logout_use_case.dart';
import 'package:food_app/features/auth/domain/usecases/is_logged_in_use_case.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final IsLoggedInUseCase isLoggedInUseCase;

  AuthBloc({
    required this.registerUseCase,
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.isLoggedInUseCase,
  }) : super(AuthInitial()) {
    on<RegisterEvent>(_register);
    on<LoginEvent>(_login);
    on<LogoutEvent>(_logout);
    on<CheckAuthStatusEvent>(_checkAuthStatus);
  }

  // =========================
  // Register
  // =========================

  Future<void> _register(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await registerUseCase(
      name: event.name,
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (_) {
        emit(AuthSuccess());
      },
    );
  }

  // =========================
  // Login
  // =========================

  Future<void> _login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await loginUseCase(
      email: event.email,
      password: event.password,
    );

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (_) {
        emit(AuthSuccess());
      },
    );
  }

  // =========================
  // Logout
  // =========================

  Future<void> _logout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    final result = await logoutUseCase();

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (_) {
        emit(AuthSuccess());
      },
    );
  }

  // =========================
  // Check Auth Status
  // =========================

  Future<void> _checkAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await isLoggedInUseCase();

    result.fold(
      (failure) {
        emit(AuthFailure(failure.message));
      },
      (isLoggedIn) {
        if (isLoggedIn) {
          emit(AuthAuthenticated());
        } else {
          emit(AuthUnauthenticated());
        }
      },
    );
  }
}
