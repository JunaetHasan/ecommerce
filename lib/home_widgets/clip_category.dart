import 'package:ecommerce_app_yt/model/category_product.dart';
import 'package:flutter/material.dart';

class ClipCategory extends StatelessWidget {
  const ClipCategory({super.key, required this.categoryProduct});
 final CategoryProduct categoryProduct;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 10,right: 10,),
          height: 60,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child:Image(
             // width: ,
              image: AssetImage(categoryProduct.imageUrl),width: 45,height: 20,) ,
        ),
        const SizedBox(height: 5,),
        Text(categoryProduct.title,style: const TextStyle(
          color: Colors.white,
        ),)
      ],
    );
  }
}
