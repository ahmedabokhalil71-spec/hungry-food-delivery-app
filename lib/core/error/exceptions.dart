abstract class AppException implements Exception {
  final String message;

  const AppException(this.message);
}

class ServerException extends AppException {
  const ServerException(super.message);
}

class AuthException extends AppException {
  const AuthException(super.message);
}

class NetworkException extends AppException {
  const NetworkException(super.message);
}
