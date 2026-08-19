// ignore_for_file: unused_local_variable

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/pay_now/domain/usecases/pay_now_use_case.dart';
import 'package:food_app/features/pay_now/presentation/controller/checkout/bloc/checkout_event.dart';
import 'package:food_app/features/pay_now/presentation/controller/checkout/bloc/checkout_state.dart';

class PayNowBloc extends Bloc<PayNowEvent, PayNowState> {
  final PayNowUseCase payNowUseCase;

  PayNowBloc({required this.payNowUseCase}) : super(PayNowInitial()) {
    on<PayNowButtonPressed>(_payNow);
  }

  Future<void> _payNow(
    PayNowButtonPressed event,
    Emitter<PayNowState> emit,
  ) async {
    for (final item in event.items) {}

    emit(PayNowLoading());

    final result = await payNowUseCase(
      orderId: event.orderId,
      items: event.items,
    );

    result.fold(
      (failure) {
        emit(PayNowFailure(failure.message));
      },
      (_) {
        emit(PayNowSuccess());
      },
    );
  }
}
