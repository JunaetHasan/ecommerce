import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/widgets/user_order_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyOrader extends StatelessWidget {
  const MyOrader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MY Order')),
      body:

      ListView.builder(
          itemCount: 10,
          itemBuilder: (context,index){
        return       UserOrderList();

      })
    );
  }
}


