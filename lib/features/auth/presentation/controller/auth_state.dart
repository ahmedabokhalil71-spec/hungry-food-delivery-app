abstract class AuthState {}

// الحالة الأولية
class AuthInitial extends AuthState {}

// أثناء تنفيذ العملية
class AuthLoading extends AuthState {}

// نجاح Register / Login / Logout
class AuthSuccess extends AuthState {}

// المستخدم بالفعل عامل Login
class AuthAuthenticated extends AuthState {}

// المستخدم مش عامل Login
class AuthUnauthenticated extends AuthState {}

// حدوث خطأ
class AuthFailure extends AuthState {
  final String message;

  AuthFailure(this.message);
}
