import 'package:ecommerce_app_yt/home_widgets/home_cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BagStack extends StatelessWidget {
  const BagStack({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: (){
            Get.to(()=> const HomeCartScreen());
          },
          child: const Icon(
            Icons.shopping_bag_outlined,
            size: 25,
            color: Colors.white,
          ),
        ),

        Positioned(
          right: 1.0,
          child: Container(
            width: 15,
            height: 15,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Center(
              child: Text('2',style: TextStyle(
                  color: Colors.redAccent.shade700,
                  fontSize: 13,
                  fontWeight: FontWeight.bold
              ),),
            ),
          ),
        )
      ],
    );
  }
}