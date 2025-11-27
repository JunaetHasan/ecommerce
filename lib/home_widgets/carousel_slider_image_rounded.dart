
import 'package:flutter/material.dart';

class CarouselSliderImageRounded extends StatelessWidget {
  const CarouselSliderImageRounded({
    super.key,
    this.height,
    this.width,
    required this.imageUrl,
     this.applyImageRadius = true,
   // required this.border,
    this.backgroundColor,
     this.fit =BoxFit.contain,
    this.padding,
    this.isImageNetwork = false,
    this.onTap,

   required this.broderRadius
  });
  final double? height, width;
  final String imageUrl;
  final bool applyImageRadius;
 // final BoxBorder border;
  final Color? backgroundColor;
  final BoxFit fit;
  final EdgeInsetsGeometry? padding;
  final bool isImageNetwork;
  final VoidCallback? onTap;
  final double broderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadiusGeometry.circular(broderRadius),
         // border: border,
          color: backgroundColor,
        ),
        child: ClipRRect(
          borderRadius: applyImageRadius
              ? BorderRadiusGeometry.circular(broderRadius)
              : BorderRadiusGeometry.zero,
          child: Image(
            image: isImageNetwork
                ? NetworkImage(imageUrl)
                : AssetImage(imageUrl),
            fit: fit,
          ),
        ),
      ),
    );
  }
}
