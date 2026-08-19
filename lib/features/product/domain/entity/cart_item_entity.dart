import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int productId;
  final String productName;
  final String productImage;
  final List<int> toppingIds;
  final List<int> sideOptionIds;

  const CartItemEntity({
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.toppingIds,
    required this.sideOptionIds,
  });

  @override
  List<Object?> get props => [
    productId,
    productName,
    productImage,
    toppingIds,
    sideOptionIds,
  ];
}
