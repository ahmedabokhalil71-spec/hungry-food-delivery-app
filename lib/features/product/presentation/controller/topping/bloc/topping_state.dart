import 'package:equatable/equatable.dart';
import 'package:food_app/features/product/domain/entity/topping_entity.dart';

abstract class ToppingState extends Equatable {
  const ToppingState();

  @override
  List<Object?> get props => [];
}

class ToppingInitial extends ToppingState {}

class ToppingLoading extends ToppingState {}

class ToppingSuccess extends ToppingState {
  final List<ToppingEntity> toppings;

  const ToppingSuccess(this.toppings);

  @override
  List<Object?> get props => [toppings];
}

class ToppingFailure extends ToppingState {
  final String message;

  const ToppingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
