import 'package:equatable/equatable.dart';
import 'package:food_app/features/pay_now/domain/entities/pay_now_entity.dart';

abstract class PayNowEvent extends Equatable {
  const PayNowEvent();

  @override
  List<Object?> get props => [];
}

class PayNowButtonPressed extends PayNowEvent {
  final int orderId;
  final List<PayNowEntity> items;

  const PayNowButtonPressed({required this.orderId, required this.items});

  @override
  List<Object?> get props => [orderId, items];
}
