import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/services/service_locator.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_bloc.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_state.dart';
import 'package:food_app/features/product/presentation/controller/add_tp_cart/bloc/add_cart_bloc.dart';
import 'package:food_app/features/product/presentation/screen/product_screen.dart';
import 'package:gap/gap.dart';

class ComponantListCartItems extends StatelessWidget {
  const ComponantListCartItems({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductBloc, ProductState>(
      listener: (context, state) {
        if (state is ProductFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        switch (state.runtimeType) {
          // =========================
          // Loading
          // =========================

          case ProductLoading:
            return const SliverToBoxAdapter(
              child: SizedBox(
                height: 300,
                child: Center(child: CircularProgressIndicator()),
              ),
            );

          // =========================
          // Success
          // =========================

          case ProductSuccess:
            final successState = state as ProductSuccess;

            // =========================
            // No Products Found
            // =========================

            if (successState.products.isEmpty) {
              return const SliverToBoxAdapter(
                child: SizedBox(
                  height: 250,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 60, color: Colors.grey),

                        SizedBox(height: 15),

                        Text(
                          'No products found',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Try searching for another product',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            // =========================
            // Products Grid
            // =========================

            return SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final product = successState.products[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider<CartBloc>(
                          create: (context) => sl<CartBloc>(),
                          child: ProductScreen(
                            productId: product.id,
                            image: product.image,
                            name: product.name,
                            description: product.description,
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.10),
                          blurRadius: 10,
                          spreadRadius: 1,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              product.image,
                              height: 100,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const SizedBox(
                                  height: 100,
                                  child: Center(
                                    child: Icon(Icons.image_not_supported),
                                  ),
                                );
                              },
                            ),
                          ),

                          const Gap(8),

                          Text(
                            product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Gap(5),

                          Text(
                            product.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),

                          const Spacer(),

                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),

                              const Gap(4),

                              Text(
                                product.rating.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }, childCount: successState.products.length),

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: .80,
              ),
            );

          // =========================
          // Failure
          // =========================

          case ProductFailure:
            return const SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: Center(child: Text('Failed to load products')),
              ),
            );

          // =========================
          // Default
          // =========================

          default:
            return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }
}
