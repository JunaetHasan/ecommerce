
import 'package:ecommerce_app_yt/path_etc/app_color.dart';
import 'package:ecommerce_app_yt/path_etc/image_path.dart';
import 'package:flutter/material.dart';

class ResentEmail extends StatelessWidget {
  const ResentEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(right: 16.0, left: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Image(image: AssetImage(ImageUrl.screen1)),
            const Text(
              'Password Resend and email send',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10,),

            const Center(
              child: Text(
                'example@gmail.com',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 10,),

            const Text(
              'Reset Password. Includ'
              'e the email '
              'address a'
              'ssociated '
              'ith your account and we\'ll send you '
              'an email with instructions to reset your password.',
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(7),
                  ),
                ),
                onPressed: () {},
                child: const Text("Done"),
              ),
            ),
            const SizedBox(height: 10),
           Center(
              child: InkWell(
                onTap: (){},
                child: const Text(
                  'Resend '
                  'Email',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
