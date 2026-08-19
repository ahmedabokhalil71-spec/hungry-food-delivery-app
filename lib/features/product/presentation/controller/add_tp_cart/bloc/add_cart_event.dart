import 'package:equatable/equatable.dart';
import 'package:food_app/features/product/domain/entity/cart_item_entity.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddToCartEvent extends CartEvent {
  final CartItemEntity cartItem;

  const AddToCartEvent(this.cartItem);

  @override
  List<Object?> get props => [cartItem];
}
