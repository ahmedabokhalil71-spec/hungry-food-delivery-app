import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_bloc.dart';
import 'package:food_app/features/home/presentation/controller/filter/bloc/filter_state.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_bloc.dart';
import 'package:food_app/features/home/presentation/controller/products/bloc/products_event.dart';
import 'package:gap/gap.dart';

class ComponantFilterHomescreen extends StatefulWidget {
  const ComponantFilterHomescreen({super.key});

  @override
  State<ComponantFilterHomescreen> createState() =>
      _ComponantFilterHomescreenState();
}

class _ComponantFilterHomescreenState extends State<ComponantFilterHomescreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryBloc, CategoryState>(
      listener: (context, state) {
        if (state is CategoryFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        switch (state.runtimeType) {
          case CategoryLoading:
            return const SizedBox(
              height: 45,
              child: Center(child: CircularProgressIndicator()),
            );

          case CategorySuccess:
            final successState = state as CategorySuccess;

            return SizedBox(
              height: 45,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: successState.categories.length + 1,
                separatorBuilder: (context, index) => const Gap(10),
                itemBuilder: (context, index) {
                  final bool isAll = index == 0;

                  final String categoryName = isAll
                      ? 'All'
                      : successState.categories[index - 1].name;

                  final bool isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });

                      if (isAll) {
                        context.read<ProductBloc>().add(
                          const GetProductsEvent(),
                        );
                      } else {
                        final categoryId =
                            successState.categories[index - 1].id;

                        context.read<ProductBloc>().add(
                          GetProductsByCategoryEvent(categoryId),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          categoryName,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            );

          case CategoryFailure:
            return const SizedBox(
              height: 45,
              child: Center(child: Text('Failed to load categories')),
            );

          default:
            return const SizedBox.shrink();
        }
      },
    );
  }
}
