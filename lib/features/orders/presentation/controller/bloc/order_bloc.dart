// ignore_for_file: unused_local_variable

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/orders/domain/usecase/get_orders_use_case.dart';
import 'package:food_app/features/orders/presentation/controller/bloc/order_event.dart';
import 'package:food_app/features/orders/presentation/controller/bloc/order_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final GetOrdersUseCase getOrdersUseCase;

  OrdersBloc({required this.getOrdersUseCase}) : super(OrdersInitial()) {
    on<GetOrdersEvent>(_getOrders);
  }

  Future<void> _getOrders(
    GetOrdersEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    final result = await getOrdersUseCase();
    result.fold(
      (failure) {
        emit(OrdersFailure(failure.message));
      },
      (orders) {
        for (final order in orders) {}
        emit(OrdersSuccess(orders));
      },
    );
  }
}
