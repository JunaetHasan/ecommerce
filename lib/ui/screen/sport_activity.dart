import 'package:ecommerce_app_yt/home_widgets/home_section_holder.dart';
import 'package:ecommerce_app_yt/home_widgets/popular_product.dart';
import 'package:ecommerce_app_yt/model/popular_category.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/path_etc/image_path.dart';
import 'package:ecommerce_app_yt/store_widgets/store_product_row.dart' show StoreProductRow;
import 'package:flutter/material.dart';

class SportActivity extends StatelessWidget {
  const SportActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0),
          child: Column(
            children: [
              Card(
                color: Colors.white,
                elevation: 2,
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  height: 200,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 7),

                            Container(
                              width: 20,
                              height: 80,
                              decoration: const BoxDecoration(
                                //color: Colors.redAccent
                              ),
                              child: const Image(
                                image: AssetImage('assets/brands/apple.jpg'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'BVa',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Icon(
                                    Icons.verified,
                                    size: 15,
                                    color: AppColor.primaryColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Product 111',
                                style: TextStyle(fontSize: 10),
                              ),
                              SizedBox(height: 20),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  StoreProductRow(
                                    image: ImageUrl.product1,

                                  ),
                                  SizedBox(width: 6,),
                                  StoreProductRow(
                                    image: ImageUrl.product1,

                                  ),
                                  SizedBox(width: 6,),

                                  StoreProductRow(
                                    image: ImageUrl.product1,

                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 15),
              HomeSectionHolder(title: 'you like product', onTap: () {}),

              GridView.builder(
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
                    popularCategoryData:
                        PopularCategoryData.categoryData[index],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


