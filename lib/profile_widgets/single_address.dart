import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:flutter/material.dart';

class SIngleAddress extends StatelessWidget {
  const SIngleAddress({
    super.key,
    required this.title,
    required this.value,
    required this.houseName,
    required this.selectedItem,
  });
  final String title, value;
  final String houseName;
  final bool selectedItem;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
      child: Container(
        height: 95,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selectedItem ? Colors.transparent : AppColor.primaryColor,
          ),
          color: selectedItem
              ? AppColor.primaryColor.withValues(alpha: 0.5)
              : null,
          //border: Border
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 5),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(value),
                  const SizedBox(height: 7),

                  Text(houseName),
                ],
              ),
              if (selectedItem)
                const Positioned(
                  top: 0,
                  bottom: 0,
                  right: 6,
                  child: Icon(Icons.done),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
