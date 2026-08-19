import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/features/home/presentation/componant/componant_filter_homescreen.dart';
import 'package:food_app/features/home/presentation/componant/componant_list_cart_items.dart';
import 'package:food_app/features/home/presentation/componant/componant_textfaild_homescreen.dart';
import 'package:food_app/features/home/presentation/componant/copmponant_header.dart';
import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_bloc.dart';
import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_event.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_bloc.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_event.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CategoryBloc>(
          create: (context) =>
              sl<CategoryBloc>()..add(const GetCategoriesEvent()),
        ),

        BlocProvider<ProductBloc>(
          create: (context) => sl<ProductBloc>()..add(const GetProductsEvent()),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(20),

                const CopmponantHeader(),

                const Gap(20),

                const ComponantTextfaildHomescreen(),
                const Gap(20),

                const ComponantFilterHomescreen(),

                const Gap(20),

                Expanded(
                  child: CustomScrollView(
                    slivers: const [ComponantListCartItems()],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
