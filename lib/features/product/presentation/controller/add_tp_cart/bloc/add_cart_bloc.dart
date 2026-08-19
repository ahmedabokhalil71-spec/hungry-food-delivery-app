import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/product/domain/usecase/add_to_cart_use_case.dart';
import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_event.dart';
import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final AddToCartUseCase addToCartUseCase;

  CartBloc(this.addToCartUseCase) : super(CartInitial()) {
    on<AddToCartEvent>(_addToCart);
  }
  Future<void> _addToCart(AddToCartEvent event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final result = await addToCartUseCase(event.cartItem);
      result.fold(
        (failure) {
          emit(CartFailure(failure.message));
        },
        (_) {
          emit(CartSuccess());
        },
      );
    } catch (e) {
      emit(CartFailure(e.toString()));
    }
  }
}
