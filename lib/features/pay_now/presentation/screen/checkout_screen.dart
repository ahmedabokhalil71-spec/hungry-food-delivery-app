// import 'package:flutter/material.dart';
// import 'package:food_app/core/utils/app_colors.dart';
// import 'package:food_app/core/widegt/custom_elevated_button.dart';
// import 'package:food_app/features/checkout/presentation/screen/Success_screen.dart';
// import 'package:gap/gap.dart';

// class CheckoutScreen extends StatelessWidget {
//   const CheckoutScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Padding(
//         padding: const EdgeInsets.all(15),
//         child: Column(
//           children: [
//             const Text(
//               "Order summary",
//               style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//             ),

//             const Gap(30),

//             Row(
//               children: [
//                 const Text("Order", style: TextStyle(fontSize: 17)),
//                 const Spacer(),
//                 const Text("16.48", style: TextStyle(fontSize: 17)),
//               ],
//             ),

//             const Gap(15),

//             Row(
//               children: [
//                 const Text("Taxes", style: TextStyle(fontSize: 17)),
//                 const Spacer(),
//                 const Text("0.3", style: TextStyle(fontSize: 17)),
//               ],
//             ),

//             const Gap(15),

//             Row(
//               children: [
//                 const Text("Delivery fees", style: TextStyle(fontSize: 17)),
//                 const Spacer(),
//                 const Text("1.5", style: TextStyle(fontSize: 17)),
//               ],
//             ),

//             const Gap(10),

//             const Divider(),

//             const Gap(25),

//             Row(
//               children: [
//                 const Text(
//                   "Total",
//                   style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
//                 ),
//                 const Spacer(),
//                 const Text(
//                   "18.9",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),

//             const Gap(15),

//             Row(
//               children: [
//                 const Text(
//                   "Estimated delivery time:",
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 ),
//                 const Spacer(),
//                 const Text(
//                   "15 - 30 mins",
//                   style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),

//             const Spacer(),

//             // الجزء السفلي
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text("Total Price", style: TextStyle(fontSize: 15)),

//                     const Gap(10),

//                     const Text(
//                       "18.19",
//                       style: TextStyle(
//                         fontSize: 17,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const Spacer(),

//                 CustomElevatedButton(
//                   text: 'Pay Now',
//                   textStyle: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   width: 180,
//                   backgroundColor: AppColors.primary,
//                   onPressed: () {
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                         builder: (BuildContext context) {
//                           return SuccessScreen();
//                         },
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),

//             const Gap(30),
//           ],
//         ),
//       ),
//     );
//   }
// }
