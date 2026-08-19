part of 'git_cart_items_cart_bloc.dart';

sealed class GitcartitemscartEvent extends Equatable {
  const GitcartitemscartEvent();

  @override
  List<Object> get props => [];
}

final class GetCartItemsCartEvent extends GitcartitemscartEvent {}

final class IncreaseCartItemEvent extends GitcartitemscartEvent {
  final int index;

  const IncreaseCartItemEvent(this.index);

  @override
  List<Object> get props => [index];
}

final class DecreaseCartItemEvent extends GitcartitemscartEvent {
  final int index;

  const DecreaseCartItemEvent(this.index);

  @override
  List<Object> get props => [index];
}
