import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laundary_app/styles/app_color.dart';

import 'orderTracking_screen.dart';

class OrderDetail extends StatelessWidget {
  const OrderDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Order Detail'),
      ),
      body: Stack(
        children: [
          // This is the scrollable content
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(bottom: 100.h), // Add padding at the bottom to prevent overlap with the button
              child: Column(
                children: [
                  Column(crossAxisAlignment:CrossAxisAlignment.center,
                   // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(image: AssetImage('assets/images/Group1.png')),
                      Text(
                        'Thank for choosing Us!',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Roboto',
                          color: MyAppColors.blue,
                        ),
                      ),
                      Text(
                        'Your pickup has been confirmed',
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Roboto',
                          color: MyAppColors.blue,
                        ),
                      ),
                    ],
                  ),
                  22.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Container(
                      width: 371.w,
                      height: 367.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(
                          color: Color.fromRGBO(233, 235, 240, 1),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 10.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [

                                Text(
                                  'Order #123 ',
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: MyAppColors.blue,
                                  ),
                                ),
                                Text(
                                  '(2 bags)',
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: MyAppColors.gray,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '11:35 AM, Thu, 15 Jun 2019 ',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: MyAppColors.gray,
                              ),
                            ),
                            5.verticalSpace,
                            Divider(
                              height: 1,
                              color: MyAppColors.gray,
                            ),
                            10.verticalSpace,
                            Text(
                              'Wash and Dry',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: MyAppColors.blue,
                              ),
                            ),
                            4.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '4 x  Tshirt  ',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      '(Men)',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: MyAppColors.gray,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$8',
                                  style: TextStyle(
                                      color: MyAppColors.red, fontFamily: 'Roboto'),
                                ),
                              ],
                            ),
                            25.verticalSpace,
                            Text(
                              'Wash and Iron',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: MyAppColors.blue,
                              ),
                            ),
                            4.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '1 x  Shirt  ',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      '(Men)',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: MyAppColors.gray,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$5',
                                  style: TextStyle(
                                      color: MyAppColors.red, fontFamily: 'Roboto'),
                                ),
                              ],
                            ),
                            4.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      '3 x  Sleveless  ',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      '(Men)',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: MyAppColors.gray,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '\$18',
                                  style: TextStyle(
                                      color: MyAppColors.red, fontFamily: 'Roboto'),
                                ),
                              ],
                            ),
                            10.verticalSpace,
                            Divider(
                              height: 1,
                              color: MyAppColors.gray,
                            ),
                            10.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'SubTotal  ',
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: MyAppColors.blue,
                                  ),
                                ),
                                Text(
                                  '\$31',
                                  style: TextStyle(
                                      color: MyAppColors.blue,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15.sp),
                                ),
                              ],
                            ),
                            4.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Delivery Charge  ',
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: MyAppColors.blue,
                                  ),
                                ),
                                Text(
                                  '\$10',
                                  style: TextStyle(
                                      color: MyAppColors.blue,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15.sp),
                                ),
                              ],
                            ),
                            10.verticalSpace,
                            Divider(
                              height: 1,
                              color: MyAppColors.gray,
                            ),
                            15.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total  ',
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    color: MyAppColors.blue,
                                  ),
                                ),
                                Text(
                                  '\$41',
                                  style: TextStyle(
                                      color: MyAppColors.red,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  20.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Pickup Address ',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                        20.verticalSpace,
                        Divider(
                          height: 1,
                          color: MyAppColors.gray,
                        ),
                        15.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.location_pin),
                                7.horizontalSpace,
                                Text(
                                  'CT7B, The Sparks, Duong Noi, Ha Dong',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ],
                            ),
                            Icon(Icons.edit),
                          ],
                        ),
                        15.verticalSpace,
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Fixed "Track Your Order" button at the bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25.r),
                  topRight: Radius.circular(25.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.7),
                    blurRadius: 10.r,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => OrdertrackingScreen()),
                  );
                  // Handle your on tap functionality here
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: MyAppColors.blue),
                    borderRadius: BorderRadius.circular(10.r),
                    color: Colors.transparent,
                  ),
                  width: 376.w,
                  height: 54.h,
                  child: Center(
                    child: Text(
                      'Track Your Order',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Roboto',
                          color: MyAppColors.primarycolor),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
