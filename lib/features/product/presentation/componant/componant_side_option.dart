import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_app/features/product/presentation/controller/option_side/bloc/side_option_bloc.dart';
import 'package:food_app/features/product/presentation/controller/option_side/bloc/side_option_state.dart';

class ComponantSideOption extends StatefulWidget {
  const ComponantSideOption({super.key, required this.onSelected});

  final ValueChanged<List<int>> onSelected;

  @override
  State<ComponantSideOption> createState() => _ComponantSideOptionState();
}

class _ComponantSideOptionState extends State<ComponantSideOption> {
  final Set<int> selectedSideOptions = {};

  void selectSideOption(int id) {
    setState(() {
      if (selectedSideOptions.contains(id)) {
        selectedSideOptions.remove(id);
      } else {
        selectedSideOptions.add(id);
      }
    });

    // إرسال الـ IDs للشاشة
    widget.onSelected(selectedSideOptions.toList());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SideOptionBloc, SideOptionState>(
      builder: (context, state) {
        if (state is SideOptionLoading) {
          return const SizedBox(
            height: 120,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is SideOptionSuccess) {
          final sideOptions = state.sideOptions;

          if (sideOptions.isEmpty) {
            return const SizedBox(
              height: 120,
              child: Center(
                child: Text(
                  'No side options found',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            );
          }

          return SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: sideOptions.length,
              separatorBuilder: (context, index) {
                return const SizedBox(width: 15);
              },
              itemBuilder: (context, index) {
                final sideOption = sideOptions[index];

                final isSelected = selectedSideOptions.contains(sideOption.id);

                return GestureDetector(
                  onTap: () {
                    selectSideOption(sideOption.id);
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
                          Column(
                            children: [
                              Expanded(
                                child: Image.network(
                                  sideOption.imageUrl,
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

                              Container(
                                height: 45,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                color: const Color(0xff3C2F2F),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        sideOption.name,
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

        if (state is SideOptionFailure) {
          return SizedBox(
            height: 120,
            child: Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          );
        }

        return const SizedBox(height: 120);
      },
    );
  }
}
