import 'package:equatable/equatable.dart';

class OrderItemEntity extends Equatable {
  final int id;
  final int orderId;
  final int? productId;
  final String productName;
  final String? productImageUrl;
  final int quantity;

  const OrderItemEntity({
    required this.id,
    required this.orderId,
    this.productId,
    required this.productName,
    this.productImageUrl,
    required this.quantity,
  });

  @override
  List<Object?> get props => [
    id,
    orderId,
    productId,
    productName,
    productImageUrl,
    quantity,
  ];
}
