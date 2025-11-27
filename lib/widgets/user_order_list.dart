import 'package:flutter/material.dart';

import '../path_etc/app_color.dart';

class UserOrderList extends StatelessWidget {
  const UserOrderList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0,right: 16.0,top: 10.0),
      child: Container(
          height: 128,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey),
            color: Colors.white,
          ),
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.ac_unit_outlined, size: 30),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Processing',
                          style: TextStyle(
                            color: AppColor.primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text('01 Jan 2025'),
                      ],
                    ),
                    Spacer(),
                    Icon(
                      Icons.arrow_forward_ios_sharp,
                      size: 20,
                      color: AppColor.primaryColor,
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Icon(Icons.data_saver_off_sharp, size: 30),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Text(
                          'Order',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ),
                        Text('GYSM22'),
                      ],
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Order',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                        ),
                        Text('20 Jan 2025'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          )
      ),
    );
  }
}