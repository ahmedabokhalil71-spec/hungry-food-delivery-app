import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/core/widegt/custom_elevated_button.dart';

import 'package:food_app/features/home/presentation/screen/main_screen.dart';

import 'package:food_app/features/product/domain/entity/cart_item_entity.dart';

import 'package:food_app/features/product/presentation/componant/componant_side_option.dart';
import 'package:food_app/features/product/presentation/componant/componant_topping.dart';

import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_bloc.dart';
import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_event.dart';
import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_state.dart';

import 'package:food_app/features/product/presentation/controller/option_side/bloc/side_option_bloc.dart';
import 'package:food_app/features/product/presentation/controller/option_side/bloc/side_option_event.dart';

import 'package:food_app/features/product/presentation/controller/topping/bloc/topping_bloc.dart';
import 'package:food_app/features/product/presentation/controller/topping/bloc/topping_event.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({
    super.key,
    required this.productId,
    required this.image,
    required this.name,
    required this.description,
  });

  final int productId;
  final String image;
  final String name;
  final String description;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<int> selectedToppingIds = [];
  List<int> selectedSideOptionIds = [];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ToppingBloc>(
          create: (context) => sl<ToppingBloc>()..add(const GetToppingsEvent()),
        ),
        BlocProvider<SideOptionBloc>(
          create: (context) =>
              sl<SideOptionBloc>()..add(const GetSideOptionsEvent()),
        ),
        BlocProvider<CartBloc>(create: (context) => sl<CartBloc>()),
      ],
      child: BlocConsumer<CartBloc, CartState>(
        listener: (context, state) {
          if (state is CartSuccess) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const MainScreen()),
              (route) => false,
            );
          }

          if (state is CartFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final isLoading = state is CartLoading;

          return Scaffold(
            appBar: AppBar(),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 180,
                          height: 250,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 15,
                                offset: const Offset(0, 7),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              widget.image,
                              width: 180,
                              height: 250,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(
                                    Icons.image_not_supported,
                                    size: 45,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.name,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                widget.description,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const Gap(20),

                    const Text(
                      'Toppings',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Gap(10),

                    ComponantTopping(
                      onSelected: (ids) {
                        setState(() {
                          selectedToppingIds = ids;
                        });
                      },
                    ),

                    const Gap(20),

                    const Text(
                      'Side options',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Gap(10),

                    ComponantSideOption(
                      onSelected: (ids) {
                        setState(() {
                          selectedSideOptionIds = ids;
                        });
                      },
                    ),

                    const Spacer(),

                    Row(
                      children: [
                        const Spacer(),

                        CustomElevatedButton(
                          text: 'Add To Cart',
                          isLoading: isLoading,
                          textStyle: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                          width: 150,
                          backgroundColor: AppColors.primary,
                          onPressed: () {
                            final cartItem = CartItemEntity(
                              productId: widget.productId,
                              productName: widget.name,
                              productImage: widget.image,
                              toppingIds: selectedToppingIds,
                              sideOptionIds: selectedSideOptionIds,
                            );

                            context.read<CartBloc>().add(
                              AddToCartEvent(cartItem),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
