import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomServiceWidget extends StatelessWidget {
  final String name;
  final String image;
  final String secondImage;

  // Constructor to accept 'name' and 'image' as parameters
  CustomServiceWidget({required this.name, required this.image, required this.secondImage});

  @override
  Widget build(BuildContext context) {
    return Card(color: Colors.white,
      margin: EdgeInsets.all(10.0),
      elevation: 5.sp,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Row(
          children: <Widget>[
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 10.w,vertical: 10.h),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Container(width: 50.w,
                  height: 50.h,
                  child: Stack(children: [Positioned(bottom: 12,right: 0.w,left: 15.w,
                    child:   Image.asset(secondImage,width: 32.w,height: 32.h,),),
                  Positioned(
                    child: ClipRRect(
                    child: Image.asset(
                      image,
                      width: 36.w,
                      height: 36.h,
                     // fit: BoxFit.cover,
                    ),
                  ),)




                  ],),
                ),

                10.horizontalSpace,
                Text(
                  name,
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Roboto'
                  ),
                ),
              ],),
            ),



          ],
        ),
      ),
    );
  }
}