import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/core/widegt/custom_elevated_button.dart';

import 'package:food_app/features/cart/presentation/componant/componant_cart.dart';
import 'package:food_app/features/cart/presentation/controller/get_cart_items/bloc/git_cart_items_cart_bloc.dart';

import 'package:food_app/features/pay_now/data/models/pay_now_model.dart';
import 'package:food_app/features/pay_now/presentation/controller/checkout/bloc/checkout_bloc.dart';
import 'package:food_app/features/pay_now/presentation/controller/checkout/bloc/checkout_event.dart';
import 'package:food_app/features/pay_now/presentation/controller/checkout/bloc/checkout_state.dart';
import 'package:food_app/features/pay_now/presentation/screen/success_screen.dart';

import 'package:gap/gap.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ============================================================
        // Cart Bloc
        // ============================================================
        BlocProvider<GitcartitemscartBloc>(
          create: (context) =>
              sl<GitcartitemscartBloc>()..add(GetCartItemsCartEvent()),
        ),

        // ============================================================
        // Pay Now Bloc
        // ============================================================
        BlocProvider<PayNowBloc>(create: (context) => sl<PayNowBloc>()),
      ],

      child: BlocListener<PayNowBloc, PayNowState>(
        listener: (context, state) {
          // ==========================================================
          // Payment Success
          // ==========================================================

          if (state is PayNowSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SuccessScreen()),
            );
          }

          // ==========================================================
          // Payment Failure
          // ==========================================================

          if (state is PayNowFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },

        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // ==========================================================
                // Cart Items
                // ==========================================================
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      BlocBuilder<GitcartitemscartBloc, GitcartitemscartState>(
                        builder: (context, state) {
                          // ==================================================
                          // Loading
                          // ==================================================

                          if (state is GitcartitemscartLoading) {
                            return const SliverFillRemaining(
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          // ==================================================
                          // Failure
                          // ==================================================

                          if (state is GitcartitemscartFailure) {
                            return SliverFillRemaining(
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(20),
                                  child: Text(
                                    state.message,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ),
                            );
                          }

                          // ==================================================
                          // Success
                          // ==================================================

                          if (state is GitcartitemscartSuccess) {
                            // -----------------------------------------------
                            // Empty Cart
                            // -----------------------------------------------

                            if (state.cartItems.isEmpty) {
                              return const SliverFillRemaining(
                                hasScrollBody: false,
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(20),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.shopping_cart_outlined,
                                          size: 80,
                                          color: Colors.grey,
                                        ),

                                        Gap(20),

                                        Text(
                                          'Your cart is empty',
                                          style: TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        Gap(10),

                                        Text(
                                          'Add some products to your cart and come back here.',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }

                            // -----------------------------------------------
                            // Cart Has Products
                            // -----------------------------------------------

                            return ComponantCart(cartItems: state.cartItems);
                          }

                          // ==================================================
                          // Initial
                          // ==================================================

                          return const SliverToBoxAdapter(child: SizedBox());
                        },
                      ),
                    ],
                  ),
                ),

                // ==========================================================
                // Bottom Pay Section
                // ==========================================================
                BlocBuilder<GitcartitemscartBloc, GitcartitemscartState>(
                  builder: (context, state) {
                    // ========================================================
                    // Hide button if:
                    // Loading
                    // Failure
                    // Initial
                    // Empty cart
                    // ========================================================

                    if (state is! GitcartitemscartSuccess ||
                        state.cartItems.isEmpty) {
                      return const SizedBox();
                    }

                    final cartItems = state.cartItems;

                    return ClipPath(
                      clipper: TopCurveClipper(),

                      child: Container(
                        margin: const EdgeInsets.only(
                          top: 10,
                          left: 15,
                          right: 15,
                          bottom: 10,
                        ),

                        padding: const EdgeInsets.fromLTRB(15, 25, 15, 15),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.10),
                              blurRadius: 10,
                              spreadRadius: 1,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            const Gap(15),

                            // ==================================================
                            // Pay Now
                            // ==================================================
                            BlocBuilder<PayNowBloc, PayNowState>(
                              builder: (context, payState) {
                                final isLoading = payState is PayNowLoading;

                                return CustomElevatedButton(
                                  backgroundColor: AppColors.primary,

                                  text: isLoading ? "Processing..." : "Pay Now",

                                  textStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),

                                  width: double.infinity,
                                  height: 50,

                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          // ============================================
                                          // Convert Cart Items
                                          // ============================================

                                          final payNowItems = cartItems.map((
                                            item,
                                          ) {
                                            return PayNowModel(
                                              id: 0,
                                              orderId: 1,
                                              productId: item.productId,
                                              productName: item.productName,
                                              productImageUrl:
                                                  item.productImage,
                                              quantity: item.quantity,
                                            );
                                          }).toList();

                                          // ============================================
                                          // Pay Now Event
                                          // ============================================

                                          context.read<PayNowBloc>().add(
                                            PayNowButtonPressed(
                                              orderId: 1,
                                              items: payNowItems,
                                            ),
                                          );
                                        },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// Top Curve Clipper
// ============================================================

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 30);

    path.quadraticBezierTo(size.width / 2, -15, size.width, 30);

    path.lineTo(size.width, size.height);

    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
