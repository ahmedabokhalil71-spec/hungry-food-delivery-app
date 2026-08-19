import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/orders/domain/entity/OrderItemEntity.dart';
import 'package:food_app/features/orders/domain/repo/repo.dart';

class GetOrdersUseCase {
  final OrdersRepository repository;

  GetOrdersUseCase(this.repository);

  Future<Either<Failure, List<OrderItemEntity>>> call() async {
    return await repository.getOrders();
  }
}
