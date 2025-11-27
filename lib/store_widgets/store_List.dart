import 'package:ecommerce_app_yt/model/brands_product.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:flutter/material.dart';

class StoreList extends StatelessWidget {
final BrandsProduct brandsProduct;
  const StoreList({
    super.key, required this.brandsProduct,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(

        width: 120,
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: Colors.grey.shade600),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 7),

                  Container(
                    width: 20,
                    height: 50,
                    decoration: const BoxDecoration(
                      //color: Colors.redAccent
                    ),
                    child: Image(
                      image: AssetImage(brandsProduct.image),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        brandsProduct.title,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Icon(brandsProduct.icon, size: 15,color: AppColor.primaryColor,),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(brandsProduct.text, style: const TextStyle(fontSize: 10)),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

