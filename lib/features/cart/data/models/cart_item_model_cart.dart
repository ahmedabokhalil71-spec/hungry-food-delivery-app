import 'package:food_app/features/cart/domain/entity/cart_item_entity.dart';

class CartItemModelCart extends CartItemEntityCart {
  const CartItemModelCart({
    required super.productId,
    required super.productName,
    required super.productImage,
    required super.toppingIds,
    required super.sideOptionIds,
    required super.quantity,
  });

  factory CartItemModelCart.fromJson(Map<String, dynamic> json) {
    return CartItemModelCart(
      productId: json['product_id'] as int,
      productName: json['product_name'] as String,
      productImage: json['product_image'] as String,
      toppingIds: List<int>.from(json['topping_ids'] ?? []),
      sideOptionIds: List<int>.from(json['side_option_ids'] ?? []),
      quantity: json['quantity'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'product_name': productName,
      'product_image': productImage,
      'topping_ids': toppingIds,
      'side_option_ids': sideOptionIds,
      'quantity': quantity,
    };
  }
}
