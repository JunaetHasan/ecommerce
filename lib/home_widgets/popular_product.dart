import 'package:ecommerce_app_yt/model/popular_category.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/ui/screen/popular_product_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PopularProduct extends StatefulWidget {
  final PopularCategoryData popularCategoryData;
  const PopularProduct({super.key, required this.popularCategoryData});

  @override
  State<PopularProduct> createState() => _PopularProductState();
}

class _PopularProductState extends State<PopularProduct> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(
          () => PopularProductDetails(
            popularCategory: widget.popularCategoryData,
          ),
        );
      },
      child: Card(
        color: Colors.white54,
        elevation: 2,
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: 280,
          width: 170,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 6.0, right: 6.0, top: 6.0),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 28,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        // border: Border.all(color: AppColor.primaryColor ,width:5),
                        color: AppColor.primaryColor,
                      ),
                      child: Center(
                        child: Text(
                          '${widget.popularCategoryData.discountPrice}%',

                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          widget.popularCategoryData.isFavorite =
                              !widget.popularCategoryData.isFavorite;
                        });
                      },
                      child: Icon(
                        widget.popularCategoryData.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: widget.popularCategoryData.isFavorite
                            ? Colors.grey
                            : Colors.redAccent,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: Image.asset(
                    fit: BoxFit.contain,
                    widget.popularCategoryData.imageUrl,
                    height: 143,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsetsGeometry.only(left: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.popularCategoryData.title),
                    Row(
                      children: [
                        Text(
                          widget.popularCategoryData.bandText,

                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(width: 10),
                        const SizedBox(height: 20),
                        Icon(
                          widget.popularCategoryData.icon,

                          color: AppColor.primaryColor,
                          size: 12,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12.9),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "\$${widget.popularCategoryData.price}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        //Text('data'),
                        Container(
                          height: 30,
                          width: 30,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            color: Colors.black,
                          ),
                          child: Icon(
                            widget.popularCategoryData.iconAdd,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
