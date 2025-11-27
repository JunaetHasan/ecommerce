import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: TextFormField(
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.search, color: Colors.black),
          hintStyle: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          contentPadding: const EdgeInsets.only(left: 15),
          hintText: 'search',
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: AppColor.primaryColor.withValues(alpha: 5),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade600),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
