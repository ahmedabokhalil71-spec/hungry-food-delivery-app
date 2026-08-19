import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/features/orders/presentation/componant/componant_order_card.dart';
import 'package:food_app/features/orders/presentation/controller/bloc/order_bloc.dart';
import 'package:food_app/features/orders/presentation/controller/bloc/order_event.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OrdersBloc>()..add(GetOrdersEvent()),
      child: const Scaffold(
        body: SafeArea(
          child: CustomScrollView(slivers: [ComponantOrderCard()]),
        ),
      ),
    );
  }
}
