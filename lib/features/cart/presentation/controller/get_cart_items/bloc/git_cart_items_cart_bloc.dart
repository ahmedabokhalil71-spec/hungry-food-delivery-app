import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:food_app/features/cart/domain/entity/cart_item_entity.dart';
import 'package:food_app/features/cart/domain/usecase/get_cart_items_use_case_cart.dart';

part 'git_cart_items_cart_event.dart';
part 'git_cart_items_cart_state.dart';

class GitcartitemscartBloc
    extends Bloc<GitcartitemscartEvent, GitcartitemscartState> {
  final GetCartItemsCartUseCase getCartItemsCartUseCase;

  GitcartitemscartBloc({required this.getCartItemsCartUseCase})
    : super(GitcartitemscartInitial()) {
    on<GetCartItemsCartEvent>(_getCartItems);
    on<IncreaseCartItemEvent>(_increaseCartItem);
    on<DecreaseCartItemEvent>(_decreaseCartItem);
  }

  Future<void> _getCartItems(
    GetCartItemsCartEvent event,
    Emitter<GitcartitemscartState> emit,
  ) async {
    emit(GitcartitemscartLoading());

    final result = await getCartItemsCartUseCase();

    result.fold(
      (failure) {
        emit(GitcartitemscartFailure(failure.message));
      },
      (cartItems) {
        emit(GitcartitemscartSuccess(cartItems));
      },
    );
  }

  void _increaseCartItem(
    IncreaseCartItemEvent event,
    Emitter<GitcartitemscartState> emit,
  ) {
    final currentState = state;

    if (currentState is GitcartitemscartSuccess) {
      final items = List<CartItemEntityCart>.from(currentState.cartItems);

      final item = items[event.index];

      items[event.index] = item.copyWith(quantity: item.quantity + 1);

      emit(GitcartitemscartSuccess(items));
    }
  }

  void _decreaseCartItem(
    DecreaseCartItemEvent event,
    Emitter<GitcartitemscartState> emit,
  ) {
    final currentState = state;

    if (currentState is GitcartitemscartSuccess) {
      final items = List<CartItemEntityCart>.from(currentState.cartItems);

      final item = items[event.index];

      if (item.quantity <= 1) {
        return;
      }

      items[event.index] = item.copyWith(quantity: item.quantity - 1);

      emit(GitcartitemscartSuccess(items));
    }
  }
}
