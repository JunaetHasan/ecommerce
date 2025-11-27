import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/state_holder/main_nav_controller.dart';
import 'package:ecommerce_app_yt/ui/screen/home_screen.dart';
import 'package:ecommerce_app_yt/ui/screen/profile_screen.dart';
import 'package:ecommerce_app_yt/ui/screen/store_screen.dart';
import 'package:ecommerce_app_yt/ui/screen/wish_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainButtomNavScreen extends StatefulWidget {
  const MainButtomNavScreen({super.key});

  @override
  State<MainButtomNavScreen> createState() => _MainButtomNavScreenState();
}

class _MainButtomNavScreenState extends State<MainButtomNavScreen> {
  final List<Widget> _screen = [
     const HomeScreen(),
     const StoreScreen(),
     const WishListScreen(),
     const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainNavController>(
      builder: (controller) {
        return Scaffold(
          body: _screen[controller.currentSelectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            elevation: 5,
            selectedItemColor: AppColor.primaryColor,
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: true,
            showSelectedLabels: true,
            currentIndex: controller.currentSelectedIndex,
            onTap: controller.changeScreen,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                icon: Icon(Icons.storefront),
                label: 'Store',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite_outline_rounded),
                label: 'WishList',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
