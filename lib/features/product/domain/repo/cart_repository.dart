import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/domain/entity/cart_item_entity.dart';

abstract class CartRepository {
  Future<Either<Failure, void>> addToCart(CartItemEntity cartItem);
}
