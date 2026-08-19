import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/product/presentation/controller/topping/bloc/topping_bloc.dart';
import 'package:food_app/features/product/presentation/controller/topping/bloc/topping_state.dart';

class ComponantTopping extends StatefulWidget {
  const ComponantTopping({super.key, required this.onSelected});

  final ValueChanged<List<int>> onSelected;

  @override
  State<ComponantTopping> createState() => _ComponantToppingState();
}

class _ComponantToppingState extends State<ComponantTopping> {
  // الـ IDs الخاصة بالـ Toppings المختارة
  final Set<int> selectedToppings = {};

  void selectTopping(int id) {
    setState(() {
      if (selectedToppings.contains(id)) {
        // إلغاء الاختيار
        selectedToppings.remove(id);
      } else {
        // إضافة الاختيار
        selectedToppings.add(id);
      }
    });

    // إرسال الـ IDs للـ ProductScreen
    widget.onSelected(selectedToppings.toList());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToppingBloc, ToppingState>(
      builder: (context, state) {
        // =========================
        // Loading
        // =========================

        if (state is ToppingLoading) {
          return const SizedBox(
            height: 120,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        // =========================
        // Failure
        // =========================

        if (state is ToppingFailure) {
          return SizedBox(
            height: 120,
            child: Center(child: Text(state.message)),
          );
        }

        // =========================
        // Success
        // =========================

        if (state is ToppingSuccess) {
          final toppings = state.toppings;

          if (toppings.isEmpty) {
            return const SizedBox(
              height: 120,
              child: Center(
                child: Text(
                  'No toppings found',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            );
          }

          return SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: toppings.length,
              separatorBuilder: (context, index) {
                return const SizedBox(width: 15);
              },
              itemBuilder: (context, index) {
                final topping = toppings[index];

                final isSelected = selectedToppings.contains(topping.id);

                return GestureDetector(
                  onTap: () {
                    selectTopping(topping.id);
                  },
                  child: SizedBox(
                    width: 120,
                    child: Card(
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: isSelected
                            ? const BorderSide(color: Colors.green, width: 2)
                            : BorderSide.none,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          // =========================
                          // Image + Name
                          // =========================
                          Column(
                            children: [
                              Expanded(
                                child: Image.network(
                                  topping.imageUrl,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        color: Colors.grey,
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // =========================
                              // Name + Icon
                              // =========================
                              Container(
                                height: 45,
                                color: const Color(0xff3C2F2F),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        topping.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),

                                    Icon(
                                      isSelected ? Icons.check : Icons.add,
                                      color: isSelected
                                          ? Colors.greenAccent
                                          : Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          // =========================
                          // Selected Check
                          // =========================
                          if (isSelected)
                            Positioned(
                              top: 7,
                              right: 7,
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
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

        return const SizedBox.shrink();
      },
    );
  }
}
