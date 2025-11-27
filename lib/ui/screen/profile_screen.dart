import 'package:ecommerce_app_yt/home_widgets/custom_clip_path.dart';
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/profile_widgets/addresses.dart';
import 'package:ecommerce_app_yt/profile_widgets/edit_profile.dart';
import 'package:ecommerce_app_yt/ui/screen/my_orader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../profile_widgets/profile_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipPath(
            clipper: CustomClipPath(),
            child: Container(
              height: 180,
              color: AppColor.primaryColor,
              child: const Center(child: CircleAvatar(radius: 30)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Jnayet Hasan',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'junayethasan@gmail.com',
                      style: TextStyle(
                        color: Colors.grey.shade900,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    Get.to(()=> const EditProfile());
                  },
                  icon: const Icon(
                    Icons.edit_calendar_outlined,
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Account Setting',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                AccountSetting(
                  icon: Icons.account_circle,
                  title: 'My Address',
                  value: 'Set shopping delivery address', onTap: () {
                    Get.to(()=> const Addresses());
                },
                ),
                AccountSetting(
                  icon: Icons.card_travel,
                  title: 'My Cart',
                  value: 'Add remove products and move to checkout', onTap: () {
                    Get.to(()=> const MyOrader());
                },
                ),
                 AccountSetting(
                  icon: Icons.input_rounded,
                  title: 'My Order',
                  value: 'In-progress and Completed Orders', onTap: () {

                 },
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    onPressed: () {},
                    child: const Text('Logout'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
