import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/core/widegt/custom_elevated_button.dart';
import 'package:food_app/features/cart/domain/entity/cart_item_entity.dart';
import 'package:food_app/features/cart/presentation/controller/get_cart_items/bloc/git_cart_items_cart_bloc.dart';
import 'package:gap/gap.dart';

class ComponantCart extends StatelessWidget {
  final List<CartItemEntityCart> cartItems;

  const ComponantCart({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final cartItem = cartItems[index];

        return SizedBox(
          height: 185,
          width: double.infinity,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        cartItem.productImage,
                        width: 111,
                        height: 102,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.image_not_supported,
                            size: 80,
                          );
                        },
                      ),

                      Text(
                        cartItem.productName,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          // =========================
                          // PLUS
                          // =========================
                          GestureDetector(
                            onTap: () {
                              context.read<GitcartitemscartBloc>().add(
                                IncreaseCartItemEvent(index),
                              );
                            },
                            child: Container(
                              height: 43,
                              width: 39,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.add, color: Colors.white),
                            ),
                          ),

                          const Gap(25),

                          // =========================
                          // QUANTITY
                          // =========================
                          Text(
                            cartItem.quantity.toString(),
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Gap(25),

                          // =========================
                          // MINUS
                          // =========================
                          GestureDetector(
                            onTap: () {
                              context.read<GitcartitemscartBloc>().add(
                                DecreaseCartItemEvent(index),
                              );
                            },
                            child: Container(
                              height: 43,
                              width: 39,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.remove,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Gap(25),

                      // =========================
                      // REMOVE
                      // =========================
                      CustomElevatedButton(
                        backgroundColor: AppColors.primary,
                        text: 'Remove',
                        textStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                        width: 150,
                        height: 40,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }, childCount: cartItems.length),
    );
  }
}
