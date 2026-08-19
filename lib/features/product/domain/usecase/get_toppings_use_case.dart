import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/domain/repo/topping_repository.dart';
import '../entity/topping_entity.dart';

class GetToppingsUseCase {
  final ToppingRepository repository;

  GetToppingsUseCase(this.repository);

  Future<Either<Failure, List<ToppingEntity>>> call() {
    return repository.getToppings();
  }
}
