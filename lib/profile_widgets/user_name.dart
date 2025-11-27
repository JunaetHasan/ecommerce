import 'package:flutter/material.dart';

class UserName extends StatelessWidget {
  const UserName({
    super.key,
    required this.title,
    required this.value,
    required this.icon, required this.onTap,
  });
  final String title, value;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(flex: 1, child: Text(title)),
          Expanded(flex: 1, child: Text(value)),
          Expanded(flex: 0, child: Icon(icon, size: 14)),
        ],
      ),
    );
  }
}
