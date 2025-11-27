import 'package:ecommerce_app_yt/model/popular_category.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/ui/screen/checkout_screen.dart';
import 'package:ecommerce_app_yt/ui/screen/product_image_show.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PopularProductDetails extends StatefulWidget {
  final PopularCategoryData popularCategory;
  const PopularProductDetails({super.key, required this.popularCategory});

  @override
  State<PopularProductDetails> createState() => _PopularProductDetailsState();
}

class _PopularProductDetailsState extends State<PopularProductDetails> {
  List<Color> colors = [
    Colors.black,
    Colors.redAccent,
    Colors.grey,
    Colors.yellow,
    Colors.purple,
  ];
  List<String> stroge = ['L', 'M', 'XL'];
  int strogeIndexChange = 0;
  int colorIndexChange = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 400,
                  child: GestureDetector(
                      onTap: (){
                        Get.to(()=> ProductImageShow(popularCategorys: widget.popularCategory,));
                      },
                      child: Image.asset(widget.popularCategory.imageUrl)),
                ),
                AppBar(
                  leading: const BackButton(color: Colors.black),
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  title: Row(
                    children: [
                      const Text(
                        'Product Details',
                        style: TextStyle(color: Colors.black),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.favorite_outline_rounded,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 15,
                  bottom: 0,
                  right: 0,
                  child: SizedBox(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.popularCategory.imageUrl.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          height: 50,
                          decoration: BoxDecoration(
                            // color: Colors.grey.shade700,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.grey, width: 1.50),
                          ),
                          child: Image(
                            image: AssetImage(widget.popularCategory.imageUrl),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
            Row(
              children: [
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 20,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: AppColor.primaryColor,
                      ),
                      child: const Center(
                        child: Text(
                          '4.5',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                const Text(
                  '\$501 - ',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                ),
                const Text(
                  '\$501 ',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                ),
                const Spacer(),
                const Icon(Icons.share),
              ],
            ),
            const SizedBox(height: 20),
            Text(widget.popularCategory.title),
            const Row(
              children: [
                Text('Stock : '),
                Text('Instock '),

                Image(width: 30, image: AssetImage('assets/brands/bata.png')),
              ],
            ),
            const Text('Color', style: TextStyle(fontSize: 19)),
            const SizedBox(height: 13),
            SizedBox(
              height: 30,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: colors.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        colorIndexChange = index;
                      });
                    },
                    child: CircleAvatar(
                      backgroundColor: colors[index],
                      child: colorIndexChange == index
                          ? const Icon(Icons.done, color: Colors.white)
                          : null,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Storage',
              style: TextStyle(color: Colors.black, fontSize: 19),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 28,
              child: ListView.builder(
                itemCount: stroge.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        strogeIndexChange = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(15),
                        color: strogeIndexChange == index
                            ? AppColor.primaryColor
                            : Colors.transparent,
                      ),
                      child: Center(
                        child: Text(
                          stroge[index],
                          style: TextStyle(
                            color: strogeIndexChange == index
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  Get.to(() => const CheckoutScreen());
                },
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 90,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Colors.grey.shade500,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 10.0),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,

                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Icon(Icons.add, color: Colors.black),
              ),
              const SizedBox(width: 10),
              const Text('2', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 10),
              Container(
                width: 45,
                height: 45,

                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: const Icon(Icons.remove, color: Colors.black),
              ),
              const Spacer(),

              Container(
                width: 180,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.black,
                ),
                child: const Center(
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.shopify, color: Colors.white, size: 30),
                      SizedBox(width: 15),
                      Text(
                        'Add To Cart',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
