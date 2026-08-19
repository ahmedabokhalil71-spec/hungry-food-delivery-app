part of 'git_cart_items_cart_bloc.dart';

sealed class GitcartitemscartState extends Equatable {
  const GitcartitemscartState();

  @override
  List<Object> get props => [];
}

final class GitcartitemscartInitial extends GitcartitemscartState {}

final class GitcartitemscartLoading extends GitcartitemscartState {}

final class GitcartitemscartSuccess extends GitcartitemscartState {
  final List<CartItemEntityCart> cartItems;

  const GitcartitemscartSuccess(this.cartItems);

  @override
  List<Object> get props => [cartItems];
}

final class GitcartitemscartFailure extends GitcartitemscartState {
  final String message;

  const GitcartitemscartFailure(this.message);

  @override
  List<Object> get props => [message];
}
