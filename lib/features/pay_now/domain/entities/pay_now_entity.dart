import 'package:equatable/equatable.dart';

class PayNowEntity extends Equatable {
  final int id;
  final int orderId;
  final int? productId;
  final String productName;
  final String? productImageUrl;
  final int quantity;

  const PayNowEntity({
    required this.id,
    required this.orderId,
    this.productId,
    required this.productName,
    this.productImageUrl,
    required this.quantity,
  });

  PayNowEntity copyWith({
    int? id,
    int? orderId,
    int? productId,
    String? productName,
    String? productImageUrl,
    int? quantity,
  }) {
    return PayNowEntity(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImageUrl: productImageUrl ?? this.productImageUrl,
      quantity: quantity ?? this.quantity,
    );
  }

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
