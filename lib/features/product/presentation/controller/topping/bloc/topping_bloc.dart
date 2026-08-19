import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/product/domain/usecase/get_toppings_use_case.dart';
import 'topping_event.dart';
import 'topping_state.dart';

class ToppingBloc extends Bloc<ToppingEvent, ToppingState> {
  final GetToppingsUseCase getToppingsUseCase;

  ToppingBloc(this.getToppingsUseCase) : super(ToppingInitial()) {
    on<GetToppingsEvent>(_getToppings);
  }

  Future<void> _getToppings(
    GetToppingsEvent event,
    Emitter<ToppingState> emit,
  ) async {
    emit(ToppingLoading());

    final result = await getToppingsUseCase();

    result.fold(
      (failure) {
        emit(ToppingFailure(failure.message));
      },
      (toppings) {
        emit(ToppingSuccess(toppings));
      },
    );
  }
}
