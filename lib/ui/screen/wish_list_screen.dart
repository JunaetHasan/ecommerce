import 'package:ecommerce_app_yt/home_widgets/popular_product.dart'
    show PopularProduct;
import 'package:ecommerce_app_yt/model/popular_category.dart';
import 'package:ecommerce_app_yt/state_holder/main_nav_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
     Get.find<MainNavController>().backToHome();
        }, icon: const Icon(Icons.arrow_back)),
        title: const Row(
          children: [Text('WishList'), Spacer(), Icon(Icons.add)],
        ),
      ),
      body: SingleChildScrollView(
        child: GridView.builder(
          itemCount: PopularCategoryData.categoryData.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.70,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemBuilder: (BuildContext context, int index) {
            return PopularProduct(
              popularCategoryData: PopularCategoryData.categoryData[index],
            );
          },
        ),
      ),
    );
  }
}
