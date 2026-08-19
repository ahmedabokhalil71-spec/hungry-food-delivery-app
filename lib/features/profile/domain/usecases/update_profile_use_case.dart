import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/profile/domain/entities/profile_entity.dart';
import 'package:food_app/features/profile/domain/repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<Either<Failure, ProfileEntity>> call({
    required String name,
    required String email,
    required String address,
    required String password,
    File? image,
  }) {
    return repository.updateProfile(
      name: name,
      email: email,
      address: address,
      password: password,
      image: image,
    );
  }
}
