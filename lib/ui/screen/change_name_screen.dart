import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/string_extensions.dart';

class ChangeNameScreen extends StatelessWidget {
  const ChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Change Name')),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'Update your name to keep profile accurate and personalized',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.black),
                  borderRadius: BorderRadius.circular(7),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                hintText: "Email",
                contentPadding: const EdgeInsetsGeometry.symmetric(
                  vertical: 15,
                ),
              ),
              validator: (String? text) {
                if (text?.isEmpty ?? true) {
                  return 'Enter your email address';
                } else if (text!.isEmail == false) {
                  return 'Enter you valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.black),
                  borderRadius: BorderRadius.circular(7),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                hintText: "Email",
                contentPadding: const EdgeInsetsGeometry.symmetric(
                  vertical: 15,
                ),
              ),
              validator: (String? text) {
                if (text?.isEmpty ?? true) {
                  return 'Enter your email address';
                } else if (text!.isEmail == false) {
                  return 'Enter you valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(7),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {


                },
                child: const Text(
                  'Save',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
