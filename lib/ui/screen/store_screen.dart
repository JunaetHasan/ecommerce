import 'package:ecommerce_app_yt/home_widgets/beg_stack.dart';
import 'package:ecommerce_app_yt/home_widgets/custom_search_bar.dart';
import 'package:ecommerce_app_yt/home_widgets/home_section_holder.dart';
import 'package:ecommerce_app_yt/model/brands_product.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/store_widgets/store_List.dart';
import 'package:ecommerce_app_yt/store_widgets/store_home_text.dart';
import 'package:ecommerce_app_yt/ui/screen/sport_activity.dart';
import 'package:flutter/material.dart';
import '../../home_widgets/custom_clip_path.dart';

class StoreScreen extends StatelessWidget {

  const StoreScreen({super.key, });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [

            SliverList(
              delegate: SliverChildListDelegate([
                ClipPath(
                  clipper: CustomClipPath(),
                  child: Container(
                    height: 200,
                    color: AppColor.primaryColor,
                    child: const Padding(
                      padding: EdgeInsets.only(left: 16, right: 16, top: 30),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              StoreHomeText(),
                              Spacer(),
                              BagStack(),
                            ],
                          ),
                          SizedBox(height: 20),
                          CustomSearchBar(),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HomeSectionHolder(title: 'Brands', onTap: () {}),
                      const SizedBox(height: 15),

                      SizedBox(
                        height: 59,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: BrandsProduct.products.length,
                          itemBuilder: (context, index) {
                            return StoreList(
                              brandsProduct: BrandsProduct.products[index],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ]),
            ),

            const SliverAppBar(
              pinned: true,
              backgroundColor: Colors.white,
              toolbarHeight: 48,
              bottom: TabBar(
                isScrollable: true,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: "Sport"),
                  Tab(text: "Furniture"),
                  Tab(text: "Electronic"),
                  Tab(text: "Clothes"),
                  Tab(text: "Cosmetics"),
                ],
              ),
            ),
          ],

          body: const TabBarView(
            children: [

              SportActivity(),

            ],
          ),
        ),
      ),
    );
  }
}
