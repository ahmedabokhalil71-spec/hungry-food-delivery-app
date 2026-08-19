import 'package:dartz/dartz.dart';
import 'package:food_app/core/error/failures.dart';
import 'package:food_app/features/product/domain/entity/cart_item_entity.dart';
import 'package:food_app/features/product/domain/repo/cart_repository.dart';

class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  Future<Either<Failure, void>> call(CartItemEntity cartItem) async {
    final result = await repository.addToCart(cartItem);
    return result;
  }
}
