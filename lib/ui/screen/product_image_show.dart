import 'package:ecommerce_app_yt/model/popular_category.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductImageShow extends StatelessWidget {
  final PopularCategoryData popularCategorys;
  const ProductImageShow({super.key, required this.popularCategorys});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image(image: AssetImage(popularCategorys.imageUrl)),
            SizedBox(height: 30,),
            SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: (){
                  Get.back();
                }, child: const Text('Close')))
          ],
        ),
      ),
    );
  }
}
