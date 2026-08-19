import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/cart/domain/entity/cart_item_entity.dart';

abstract class CartRepositoryCart {
  Future<Either<Failure, List<CartItemEntityCart>>> getCartItems();
}
