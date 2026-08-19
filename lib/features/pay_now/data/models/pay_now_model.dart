import 'package:food_app/features/pay_now/domain/entities/pay_now_entity.dart';

class PayNowModel extends PayNowEntity {
  const PayNowModel({
    required super.id,
    required super.orderId,
    super.productId,
    required super.productName,
    super.productImageUrl,
    required super.quantity,
  });

  factory PayNowModel.fromJson(Map<String, dynamic> json) {
    return PayNowModel(
      id: json['id'] as int,
      orderId: json['order_id'] as int,
      productId: json['product_id'] as int?,
      productName: json['product_name'] as String,
      productImageUrl: json['product_image_url'] as String?,
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'product_id': productId,
      'product_name': productName,
      'product_image_url': productImageUrl,
      'quantity': quantity,
    };
  }
}
