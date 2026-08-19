import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/exceptions.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/data/datasources/topping_remote_data_source.dart';
import 'package:food_app/features/product/domain/entity/topping_entity.dart';
import 'package:food_app/features/product/domain/repo/topping_repository.dart';

class ToppingRepositoryImpl implements ToppingRepository {
  final ToppingRemoteDataSource remoteDataSource;

  ToppingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<ToppingEntity>>> getToppings() async {
    try {
      final toppings = await remoteDataSource.getToppings();

      return Right(toppings);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
