import 'package:ecommerce_app_yt/profile_widgets/user_name.dart';
import 'package:ecommerce_app_yt/ui/screen/change_name_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.arrow_back),
        ),
        title: const Text('Edit Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Stack(
              children: [
                const Center(child: CircleAvatar(radius: 30)),
                Positioned(
                  top: 20,
                  left: 175,

                  // top: 20,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit_road_sharp),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 80),
            Divider(color: Colors.grey.shade700, height: 5),
            const SizedBox(height: 20),
            const Text('Account Setting', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 15),
            UserName(
              title: 'Name',
              value: 'Junayet Hasan',
              icon: Icons.arrow_forward_ios_sharp, onTap: () { 
                Get.to((const ChangeNameScreen()));
            },
            ),
             const SizedBox(height: 15),
             UserName(
              title: 'username',
              value: 'junayethasan1122',
              icon: Icons.arrow_forward_ios_sharp, onTap: () {
               Get.to((const ChangeNameScreen()));
             },
            ),
            const SizedBox(height: 20),
            Divider(color: Colors.grey.shade700, height: 5),
            const SizedBox(height: 20),

            const Text('Profile Setting', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),

            const SizedBox(height: 15),
            UserName(title: 'User ID', value: '2250', icon: Icons.copy, onTap: (){

            }),
            const SizedBox(height: 15),

          UserName(
              title: 'Email',
              value: 'junayethasan@gmail.com',
              icon: Icons.arrow_forward_ios_sharp, onTap: () {  },
            ),
             SizedBox(height: 15),

            UserName(
              title: 'Phone Number',
              value: '01800000000',
              icon: Icons.arrow_forward_ios_sharp, onTap: () {  },
            ),
            const SizedBox(height: 15),

            UserName(
              title: 'User ID',
              value: '22335',
              icon: Icons.arrow_forward_ios_sharp, onTap: () {  },
            ),

            const SizedBox(height: 20),
            Divider(color: Colors.grey.shade700, height: 5),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Close Account',
                  style: TextStyle(color: Colors.redAccent),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
