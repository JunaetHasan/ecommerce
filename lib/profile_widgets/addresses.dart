import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/profile_widgets/single_address.dart';
import 'package:flutter/material.dart';

class Addresses extends StatelessWidget {
  const Addresses({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Addresses')),
      body: const Column(
        children: [
          SIngleAddress(
            title: 'Junayet Hasan',
            value: '+9988888222',
            houseName: 'House No :01,Nakla ,Sherpur ,Dhaka',
            selectedItem: true,
          ),
          SIngleAddress(
            title: 'Junayet Hasan',
            value: '+9988888222',
            houseName: 'House No :01,Nakla ,Sherpur ,Dhaka',
            selectedItem: false,
          ),
          SIngleAddress(
            title: 'Junayet Hasan',
            value: '+9988888222',
            houseName: 'House No :01,Nakla ,Sherpur ,Dhaka',
            selectedItem: false,
          ),
          SIngleAddress(
            title: 'Junayet Hasan',
            value: '+9988888222',
            houseName: 'House No :01,Nakla ,Sherpur ,Dhaka',
            selectedItem: false,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(12),
        ),
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
