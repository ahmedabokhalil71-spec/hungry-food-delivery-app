import 'package:flutter/material.dart';
import 'package:food_app/core/utils/app_colors.dart';
import 'package:food_app/features/cart/presentation/screen/cart_screen.dart';
import 'package:food_app/features/home/presentation/screen/home_screen.dart';
import 'package:food_app/features/orders/presentation/screen/orders_screen.dart';
import 'package:food_app/features/profile/presentation/screen/Profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const CartScreen(),
    const OrdersScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),

        child: BottomNavigationBar(
          backgroundColor: AppColors.primary,

          currentIndex: currentIndex,

          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,

          selectedLabelStyle: const TextStyle(color: Colors.white),

          unselectedLabelStyle: const TextStyle(color: Colors.white),

          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          type: BottomNavigationBarType.fixed,

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, color: Colors.white),
              activeIcon: Icon(Icons.home, color: Colors.white),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined, color: Colors.white),
              activeIcon: Icon(Icons.shopping_cart, color: Colors.white),
              label: 'Cart',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined, color: Colors.white),
              activeIcon: Icon(Icons.receipt_long, color: Colors.white),
              label: 'Orders',
            ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, color: Colors.white),
              activeIcon: Icon(Icons.person, color: Colors.white),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
