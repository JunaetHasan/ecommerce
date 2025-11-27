
import 'package:flutter/material.dart';

class ClipText extends StatelessWidget {
  const ClipText({super.key, required this.title});


  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(title,style: const TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w300
    ),
      );
  }
}

