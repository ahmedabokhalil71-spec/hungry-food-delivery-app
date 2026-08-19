import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/orders/domain/entity/OrderItemEntity.dart';

abstract class OrdersRepository {
  Future<Either<Failure, List<OrderItemEntity>>> getOrders();
}
