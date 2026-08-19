import 'package:flutter/material.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:gap/gap.dart';

class CopmponantHeader extends StatelessWidget {
  const CopmponantHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset("assets/logo/Hungry_.png", color: AppColors.primary),
            const CircleAvatar(
              radius: 25,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.white),
            ),
          ],
        ),

        const Gap(10),

        const Text("Hello, Ahmed Abo khalil", style: TextStyle(fontSize: 16)),
      ],
    );
  }
}
