import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_app_yt/model/category_product.dart';
import 'package:ecommerce_app_yt/model/home_banner_controller.dart';
import 'package:ecommerce_app_yt/model/popular_category.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/path_etc/image_path.dart';
import 'package:ecommerce_app_yt/home_widgets/banner_dot_navigation.dart';
import 'package:ecommerce_app_yt/home_widgets/clip_category.dart';
import 'package:ecommerce_app_yt/home_widgets/clip_text.dart';
import 'package:ecommerce_app_yt/home_widgets/custom_clip_path.dart';
import 'package:ecommerce_app_yt/home_widgets/custom_search_bar.dart';
import 'package:ecommerce_app_yt/home_widgets/home_section_holder.dart';
import 'package:ecommerce_app_yt/home_widgets/popular_product.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../home_widgets/beg_stack.dart';
import '../../home_widgets/carousel_slider_image_rounded.dart';
import '../../home_widgets/home_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //slider controller
  final sliderController = Get.put(HomeBannerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipPath(
              clipper: CustomClipPath(),
              child: Container(
                height: 300,
                color: AppColor.primaryColor,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16.0,
                    top: 30.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [HomeText(), BagStack()],
                      ),
                      const SizedBox(height: 30),
                      const ClipText(title: "Popular Category"),
                      const SizedBox(height: 25),
                      //Category product list row
                      SizedBox(
                        height: 110,
                        width: double.infinity,

                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: CategoryProduct.categoryProduct.length,
                          itemBuilder: (context, index) {
                            return ClipCategory(
                              categoryProduct:
                                  CategoryProduct.categoryProduct[index],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const CustomSearchBar(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CarouselSlider(
                    carouselController: sliderController.caroselController,

                    items: const [
                      CarouselSliderImageRounded(
                        imageUrl: ImageUrl.banner1,
                        broderRadius: 10,
                      ),
                      CarouselSliderImageRounded(
                        imageUrl: ImageUrl.banner2,
                        broderRadius: 10,
                      ),
                      CarouselSliderImageRounded(
                        imageUrl: ImageUrl.banner3,
                        broderRadius: 10,
                      ),
                      CarouselSliderImageRounded(
                        imageUrl: ImageUrl.banner4,
                        broderRadius: 10,
                      ),
                      CarouselSliderImageRounded(
                        imageUrl: ImageUrl.banner5,
                        broderRadius: 10,
                      ),
                      CarouselSliderImageRounded(
                        imageUrl: ImageUrl.banner6,
                        broderRadius: 10,
                      ),
                    ],
                    options: CarouselOptions(
                      viewportFraction: 1.0,
                      onPageChanged: (index, reason) {
                        sliderController.onSliderChange(index);
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  const BannerDotNavigation(),
                  const SizedBox(height: 15),
                  HomeSectionHolder(title: 'Popular Product', onTap: () {}),
                  const SizedBox(height: 15),

                  GridView.builder(
                    itemCount: PopularCategoryData.categoryData.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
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
          ],
        ),
      ),
    );
  }
}
