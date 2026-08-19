import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:food_app/core/utils/app_colors.dart';

import 'package:food_app/features/orders/presentation/controller/bloc/order_bloc.dart';
import 'package:food_app/features/orders/presentation/controller/bloc/order_state.dart';

import 'package:gap/gap.dart';

class ComponantOrderCard extends StatelessWidget {
  const ComponantOrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersBloc, OrdersState>(
      builder: (context, state) {
        // ============================================================
        // Loading
        // ============================================================

        if (state is OrdersLoading) {
          return const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        // ============================================================
        // Failure
        // ============================================================

        if (state is OrdersFailure) {
          return SliverFillRemaining(
            hasScrollBody: false,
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

        // ============================================================
        // Success
        // ============================================================

        if (state is OrdersSuccess) {
          // ==========================================================
          // No Orders
          // ==========================================================

          if (state.orders.isEmpty) {
            return const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 80,
                      color: Colors.grey,
                    ),

                    Gap(20),

                    Text(
                      "No Orders",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Gap(10),

                    Text(
                      "You don't have any orders yet.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          }

          // ==========================================================
          // Orders
          // ==========================================================

          return SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final order = state.orders[index];

              return Card(
                margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),

                elevation: 3,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(15),

                  child: Column(
                    children: [
                      // ==================================================
                      // Product Information
                      // ==================================================
                      SizedBox(
                        height: 102,

                        child: Row(
                          children: [
                            // ==============================================
                            // Product Image
                            // ==============================================
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),

                              child: SizedBox(
                                width: 111,
                                height: 102,

                                child:
                                    order.productImageUrl != null &&
                                        order.productImageUrl!.isNotEmpty
                                    ? Image.network(
                                        order.productImageUrl!,
                                        width: 111,
                                        height: 102,
                                        fit: BoxFit.cover,

                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Image.asset(
                                                "assets/image/image 5.png",
                                                width: 111,
                                                height: 102,
                                                fit: BoxFit.cover,
                                              );
                                            },
                                      )
                                    : Image.asset(
                                        "assets/image/image 5.png",
                                        width: 111,
                                        height: 102,
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ),

                            const Gap(20),

                            // ==============================================
                            // Product Details
                            // ==============================================
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                mainAxisAlignment: MainAxisAlignment.center,

                                children: [
                                  Text(
                                    order.productName,

                                    maxLines: 2,

                                    overflow: TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const Gap(10),

                                  Text(
                                    "Qty : X${order.quantity}",

                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Gap(12),

                      // ==================================================
                      // Order Again Button
                      // ==================================================
                      SizedBox(
                        width: double.infinity,
                        height: 45,

                        child: ElevatedButton(
                          onPressed: () {
                            // هنا بعدين نعمل
                            // Add To Cart / Order Again
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),

                            elevation: 0,
                          ),

                          child: const Text(
                            "Order Again",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }, childCount: state.orders.length),
          );
        }

        // ============================================================
        // Initial
        // ============================================================

        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}
