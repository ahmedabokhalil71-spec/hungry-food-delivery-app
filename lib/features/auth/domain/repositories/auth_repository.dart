import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> register({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, bool>> isLoggedIn();

  Future<Either<Failure, void>> logout();
}
