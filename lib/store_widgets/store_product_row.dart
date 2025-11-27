import 'package:flutter/material.dart';

class StoreProductRow extends StatelessWidget {
  const StoreProductRow({
    super.key, required this.image,
  });
final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey,
          width: 1.5,
        ),
      ),
      width: 100,
      height: 100,
      child: Image(
        image: AssetImage(image),
      ),
    );
  }
}