import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import '../entity/topping_entity.dart';

abstract class ToppingRepository {
  Future<Either<Failure, List<ToppingEntity>>> getToppings();
}
