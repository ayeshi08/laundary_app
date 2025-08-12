import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/app_color.dart';
import '../widget/appBar_widget.dart';
import '../widget/custom_service_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      appBar: CustomAppBar(title: '',),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child:
        Column(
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
                              width: 20,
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
            18.verticalSpace,
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor:
                    Color.fromRGBO(243, 243, 243, 1), // Grey background color
                prefixIcon: Icon(
                  Icons.search,
                  color: Color.fromRGBO(89, 87, 87, 1),
                ), // Search icon on the left
                hintText: 'Search Services', // Placeholder text
                hintStyle: TextStyle(
                    color: Color.fromRGBO(89, 87, 87, 1),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Roboto'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r), // Rounded corners
                  borderSide: BorderSide.none, // Remove the default border
                ),
                contentPadding: EdgeInsets.symmetric(
                    vertical: 10.0), // Padding inside the text field
              ),
            ),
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
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Last Orders',
                style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: MyAppColors.blue),
              ),
            ),
           Expanded(
             child:
             ListView.builder(
                   itemCount: 3,// Number of items in the list
                       itemBuilder: (context, index) {
                   return Card(color: Colors.grey.shade100,
                     child: ListTile(
                     leading: Icon(Icons.timer,color: Colors.orangeAccent,), // Icon or widget on the left side
                     title: Row(mainAxisAlignment: MainAxisAlignment.start,
                       children: [
                       Text('Order #123 ',style: TextStyle(color: MyAppColors.blue,fontSize: 16,fontWeight: FontWeight.w500,fontFamily: 'Roboto'),),
                       Text('(2 bags)',style: TextStyle(fontFamily: 'Roboto',color: MyAppColors.gray,fontSize: 12),),
                     ],),// The main text of the tile
                     subtitle:
                     Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Column(crossAxisAlignment: CrossAxisAlignment.start,
                                   children: [
                                     Text('10:00',style: TextStyle(color: MyAppColors.blue,
                      fontFamily: 'Roboto',fontSize: 14.sp,fontWeight: FontWeight.bold),),
                                     Text('Thu, 1 Apr',style: TextStyle(fontFamily: 'Roboto',fontSize: 12.sp,fontWeight: FontWeight.w400,color: MyAppColors.gray),),
                                   ],
                         ),
                         Column(
                                   children: [
                                     Text('20:00',style: TextStyle(color: MyAppColors.blue,
                      fontFamily: 'Roboto',fontSize: 14.sp,fontWeight: FontWeight.bold),),
                                     Text('Thu, 1 Apr',style: TextStyle(fontFamily: 'Roboto',fontSize: 12.sp,fontWeight: FontWeight.w400),),
                                   ],
                         ),
                       ],
                     ),
                         // Optional subtitle
                     trailing: Text('\$20:00',style: TextStyle(color: Colors.red,
                         fontFamily: 'Roboto',fontSize: 14.sp,fontWeight: FontWeight.bold),),
                     // onTap: () {
                     // // Handle tap event
                     // print('Tapped on ${items[index]}');
                     // },
                     ),
                   );
                   },
                 ),
           ),
          ],
        ),
      ),
    );
  }
}
