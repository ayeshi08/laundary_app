import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../styles/app_color.dart';
import '../widget/dotedDivider_widget.dart';

class OrdertrackingScreen extends StatelessWidget {
  const OrdertrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_rounded),
        ),
      ),
      body:

      Stack(
        children: [
          SingleChildScrollView(
            child:
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),

              child:
              Padding(
                padding:  EdgeInsets.only(bottom: 100.h),

                child: Column(
                  children: [
                    Center(
                      child:
                      Column(
                        children: [
                          Image.asset('assets/images/Group1.png'),
                          SizedBox(height: 20.h),
                          Text(
                            'Thank you for choosing Us!',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Roboto',
                              color: MyAppColors.blue,
                            ),
                          ),
                          SizedBox(height: 10.h),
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
                    ),
                    SizedBox(height: 20.h),

                    /// Timeline starts here
                              Column(
                children: [
                  _buildStepWithDivider(
                    icon: 'assets/images/delivery-box 1.png',
                    title: 'Confirmed',
                    date: 'Wed, 6 Jun 2019',
                    time: '10:00 PM',
                    showDivider: true,
                  ),
                  _buildStepWithDivider(
                    icon: 'assets/images/n1.png',
                    title: 'Picked',
                    date: 'Wed, 6 Jun 2019',
                    time: '10:30 PM',
                    showDivider: true,
                  ),
                  _buildStepWithDivider(
                    icon: 'assets/images/time-left 1.png',
                    title: 'In Transit',
                    date: 'Thu, 7 Jun 2019',
                    time: '11:00 AM',
                    showDivider: true,
                  ),
                  _buildStepWithDivider(
                    icon: 'assets/images/delivery-box 2.png',
                    title: 'Delivered',
                    date: 'Thu, 7 Jun 2019',
                    time: '01:00 PM',
                    showDivider: false,
                  ),

                ],
                              ),

                ]),
              ),
                ),
          ),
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
      ) );
  }

  Widget _buildStepWithDivider({
    required String icon,
    required String title,
    required String date,
    required String time,
    required bool showDivider,
  }) {
    double iconSize = 24.w; // Responsive & consistent in both orientations

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Image.asset(
              icon,
              width: iconSize,
              height: iconSize,
              fit: BoxFit.contain,
            ),
          4.verticalSpace,
            if (showDivider)
              VerticalDottedDivider(
                dotCount: 5,
                portraitDotHeight: 10.0,  // Taller in portrait
                landscapeDotHeight: 14.0, // Still elongated in landscape
              ),

          ],
        ),
        SizedBox(width: 12.w),
        Expanded(
          child:
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: MyAppColors.blue,
                        ),
                      ),
                      Text(
                        '($date)',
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
                    time,
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: MyAppColors.blue,
                    ),
                  ),
                ],
              ),

              /// Show horizontal divider only if `showDivider` is true
              if (showDivider)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: Divider(
                    color: MyAppColors.gray.withOpacity(0.4),
                    thickness: 1,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }




}
