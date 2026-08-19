import 'package:equatable/equatable.dart';

class CartItemEntityCart extends Equatable {
  final int productId;
  final String productName;
  final String productImage;
  final List<int> toppingIds;
  final List<int> sideOptionIds;
  final int quantity;

  const CartItemEntityCart({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.toppingIds,
    required this.sideOptionIds,
    this.quantity = 1,
  });

  CartItemEntityCart copyWith({
    int? productId,
    String? productName,
    String? productImage,
    List<int>? toppingIds,
    List<int>? sideOptionIds,
    int? quantity,
  }) {
    return CartItemEntityCart(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      toppingIds: toppingIds ?? this.toppingIds,
      sideOptionIds: sideOptionIds ?? this.sideOptionIds,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [
    productId,
    productName,
    productImage,
    toppingIds,
    sideOptionIds,
    quantity,
  ];
}
