import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/exceptions.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/data/datasources/side_option.remote_data_source.dart';
import 'package:food_app/features/product/domain/entity/side_option_entity.dart';
import 'package:food_app/features/product/domain/repo/side_option_repository.dart';

class SideOptionRepositoryImpl implements SideOptionRepository {
  final SideOptionRemoteDataSource remoteDataSource;

  SideOptionRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<SideOptionEntity>>> getSideOptions() async {
    try {
      final sideOptions = await remoteDataSource.getSideOptions();

      return Right(sideOptions);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
