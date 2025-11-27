import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/path_etc/image_path.dart';
import 'package:ecommerce_app_yt/ui/screen/custom_stepper.dart';
import 'package:flutter/material.dart';

class HomeCartScreen extends StatelessWidget {
  const HomeCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, top: 16.0,right: 16.0),
        child: ListView.separated(
          separatorBuilder: (BuildContext context, int index) {
            return const Divider(color: AppColor.primaryColor, height: 30);
          },
          itemCount: 16,
          itemBuilder: (context, index) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Image(
                  image: AssetImage(ImageUrl.product1),
                  width: 60.0,
                  height: 60.0,
                ),
                const SizedBox(width: 13.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('iPhone', style: TextStyle(fontSize: 16)),
                          SizedBox(width: 8),
                          Icon(
                            Icons.verified,
                            color: AppColor.primaryColor,
                            size: 16,
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      const Text('iPhone 11 GB W'),
                      const SizedBox(height: 3),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Color',
                              style: TextStyle(color: AppColor.primaryColor),
                            ),
                            TextSpan(
                              text: 'Black White',
                              style: TextStyle(color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomStepper(
                            lowerLimit: 1,
                            upperLimit: 10,
                            stepValue: 1,
                            value: 1,
                            onChange: (value) {},
                          ),
                          const Spacer(),
                          const Text('\$1110',style: TextStyle(
                            fontSize: 18,fontWeight: FontWeight.w500
                          ),)
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
