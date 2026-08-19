import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/cart/domain/entity/cart_item_entity.dart';
import 'package:food_app/features/cart/domain/repo/cart_repository_cart.dart';

class GetCartItemsCartUseCase {
  final CartRepositoryCart repository;

  GetCartItemsCartUseCase({required this.repository});

  Future<Either<Failure, List<CartItemEntityCart>>> call() {
    return repository.getCartItems();
  }
}
