import 'package:ecommerce_app_yt/application/state_holder_binder.dart';
import 'package:ecommerce_app_yt/buttom_nav_screen/main_buttom_nav_screen.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EcommerceAppYt extends StatelessWidget {
  const EcommerceAppYt({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: StateHolderBinder(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        useMaterial3: false,
        primarySwatch: MaterialColor(
          AppColor.primaryColor.value,
          AppColor.color,
        ),
      ),
      themeMode: ThemeMode.light,

      home: const MainButtomNavScreen(),
    );
  }
}
