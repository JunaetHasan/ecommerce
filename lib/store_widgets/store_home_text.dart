import 'package:flutter/material.dart';

class StoreHomeText extends StatelessWidget {
  const StoreHomeText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Text('Store',style: TextStyle(
        fontWeight: FontWeight.w500,color: Colors.white,
        fontSize: 20
    ),);
  }
}