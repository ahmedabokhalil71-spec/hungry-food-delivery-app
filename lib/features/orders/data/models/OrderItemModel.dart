import 'package:food_app/features/orders/domain/entity/OrderItemEntity.dart';

class OrderItemModel extends OrderItemEntity {
  const OrderItemModel({
    required super.id,
    required super.orderId,
    super.productId,
    required super.productName,
    super.productImageUrl,
    required super.quantity,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'] as int,
      orderId: json['order_id'] as int,
      productId: json['product_id'] as int?,
      productName: json['product_name'] as String,
      productImageUrl: json['product_image_url'] as String?,
      quantity: json['quantity'] as int,
    );
  }
}
