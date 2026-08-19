import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:food_app/features/profile/domain/entities/profile_entity.dart';
import 'package:food_app/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, ProfileEntity>> getProfile() async {
    try {
      final result = await remoteDataSource.getProfile();

      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile({
    required String name,
    required String email,
    required String address,
    required String password,
    File? image,
  }) async {
    try {
      final result = await remoteDataSource.updateProfile(
        name: name,
        email: email,
        address: address,
        password: password,
        image: image,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
