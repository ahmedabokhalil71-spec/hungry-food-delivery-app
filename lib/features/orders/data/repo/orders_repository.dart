import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/orders/data/datasourse/OrdersRemoteDataSource.dart';
import 'package:food_app/features/orders/domain/entity/OrderItemEntity.dart';
import 'package:food_app/features/orders/domain/repo/repo.dart';

class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;

  OrdersRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<OrderItemEntity>>> getOrders() async {
    try {
      final result = await remoteDataSource.getOrders();

      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
