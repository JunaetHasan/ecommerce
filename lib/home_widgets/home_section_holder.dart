import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:flutter/material.dart';

class HomeSectionHolder extends StatelessWidget {
  const HomeSectionHolder({super.key, required this.title, required this.onTap,});
final String title;
final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,style: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 18
        ),),
        const Spacer(),
        GestureDetector(
          onTap: onTap,
          child: const Text('SeeAll',style: TextStyle(
            color: AppColor.primaryColor,
            fontWeight: FontWeight.w400
          ),),
        ),
      ],
    );
  }
}
