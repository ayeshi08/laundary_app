import 'package:flutter/material.dart';

import '../styles/app_color.dart';
import '../widget/appBar_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widget/custom_service_widget.dart';
import '../widget/itemType_widget.dart';
import 'cart_screen.dart';
import 'home_screen.dart';

class AddItemScreen extends StatelessWidget {
  const AddItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  
      Stack(
        children: [
          Scaffold(backgroundColor: Colors.white,
          appBar: CustomAppBar(title: '',),
          body:
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 18.w),
            child:
            SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage:
                            AssetImage('assets/images/Mask Group.png'),
                            radius: 25.r,
                          ),
                          10.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi, Gulam Abbas',
                                style: TextStyle(
                                    color: MyAppColors.blue,
                                    fontFamily: 'Roboto',
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w500),
                              ),
                              6.verticalSpace,
                              Row(
                                children: [
                                  Text(
                                    'Free User',
                                    style: TextStyle(
                                        color: MyAppColors.blue,
                                        fontFamily: 'Roboto',
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  VerticalDivider(
                                    color: Colors.black,
                                    thickness: 1,
                                    width: 20.w,
                                  ),
                                  Text(
                                    'Active Orders: ',
                                    style: TextStyle(
                                        color: MyAppColors.blue,
                                        fontFamily: 'Roboto',
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  Text(
                                    '100',
                                    style: TextStyle(
                                        color: MyAppColors.blue,
                                        fontFamily: 'Roboto',
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w600),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      Icon(
                        Icons.notifications_none_sharp,
                        color: Colors.red,
                      )
                    ],
                  ),
               30.verticalSpace,

                   SingleChildScrollView(
                     child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Item Type',style: TextStyle(color: Colors.black,fontSize: 14.sp,fontFamily: 'Roboto',fontWeight: FontWeight.w400),),
                          CustomDropdown(items: ['T-shirt', 'Shirt', 'Sleeveless'], dropdownNumber: 1,),
                          30.verticalSpace,
                          Text('Gender',style: TextStyle(color: Colors.black,fontSize: 14.sp,fontFamily: 'Roboto',fontWeight: FontWeight.w400),),
                          CustomDropdown(items: ['Male', 'Female'],dropdownNumber: 2,),
                     30.verticalSpace,
                          Text('Quantity',style: TextStyle(color: Colors.black,fontSize: 14.sp,fontFamily: 'Roboto',fontWeight: FontWeight.w400),),
                     TextFormField(
                       decoration: InputDecoration(
                         // labelText: 'Enter Quantity',
                         // labelStyle: TextStyle(color: Colors.black,fontSize: 14.sp,fontFamily: 'Roboto',fontWeight: FontWeight.w400),  // Label color (gray)
                         filled: true,
                         fillColor: Color.fromRGBO(233, 235, 240, 1),// Background color (light gray)
                         hintText: 'Enter Quantity',

                         contentPadding: EdgeInsets.symmetric(vertical: 8.h,horizontal: 16.w),
                         hintStyle: TextStyle(color: Colors.black ),  // Hint text color (gray)
                         border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10.r),
                           borderSide: BorderSide.none,  // Remove border
                         ),
                       ),),
                          30.verticalSpace,
                          Text('Price (per Item)',style: TextStyle(color: Colors.black,fontSize: 14.sp,fontFamily: 'Roboto',fontWeight: FontWeight.w400),),
                          TextFormField(
                            decoration: InputDecoration(
                              // labelText: 'Enter Quantity',
                              // labelStyle: TextStyle(color: Colors.black,fontSize: 14.sp,fontFamily: 'Roboto',fontWeight: FontWeight.w400),  // Label color (gray)
                              filled: true,
                              fillColor: Color.fromRGBO(233, 235, 240, 1),// Background color (light gray)
                              hintText: 'Enter ',

                              contentPadding: EdgeInsets.symmetric(vertical: 8.h,horizontal: 16.w),
                              hintStyle: TextStyle(color: Colors.black ),  // Hint text color (gray)
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide.none,  // Remove border
                              ),
                            ),),
                          10.verticalSpace,
                          Align(
                            alignment: Alignment.topLeft,
                            child: Text(
                              'Services',
                              style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp,
                                  color: MyAppColors.blue),
                            ),
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal, // Makes the row scrollable horizontally
                            child: Row(
                              children: [
                                CustomServiceWidget(
                                  name: 'Wash',
                                  image: 'assets/images/washing-machine 1.png',
                                  secondImage: 'assets/images/Ellipse 16.png',
                                ),
                                10.horizontalSpace,
                                CustomServiceWidget(
                                  name: 'Fold',
                                  image: 'assets/images/laundry 1.png',
                                  secondImage: 'assets/images/Ellipse1.png',
                                ),
                                10.horizontalSpace,
                                CustomServiceWidget(
                                  name: 'Dry',
                                  image: 'assets/images/laundry 2.png',
                                  secondImage: 'assets/images/Ellipse 2.png',
                                ),
                                10.horizontalSpace,
                                CustomServiceWidget(
                                  name: 'Iron',
                                  image: 'assets/images/laundry1 1.png',
                                  secondImage: 'assets/images/Ellipse 3.png',
                                ),
                              ],
                            ),
                          ),
                      10.verticalSpace,
                          GestureDetector(onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => CartScreen()),
                            );
                          },
                            child:
                            Container(decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              color: MyAppColors.primarycolor,
                            ),
                              width:376.w ,
                              height: 54.h,
                              child:
                              Center(child: Text('Add to Cart',
                                style: TextStyle(
                                    fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Roboto',color: Colors.white),)),
                            ),
                          ),
                        ],
                      ),
                   ),




                ],
              ),
            ),
          ),
              ),
        ],
      );
  }
}
