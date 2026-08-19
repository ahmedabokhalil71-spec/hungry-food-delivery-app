import 'package:food_app/features/product/domain/entity/cart_item_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required super.productId,
    required super.productName,
    required super.productImage,
    required super.toppingIds,
    required super.sideOptionIds,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['product_id'],
      productName: json['product_name'],
      productImage: json['product_image'],
      toppingIds: List<int>.from(json['topping_ids'] ?? []),
      sideOptionIds: List<int>.from(json['side_option_ids'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'product_name': productName,
      'product_image': productImage,
      'topping_ids': toppingIds,
      'side_option_ids': sideOptionIds,
    };
  }
}
