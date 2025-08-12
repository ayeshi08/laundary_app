import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../provider/counter_provider.dart';
import '../styles/app_color.dart';
import 'orderDetail_screen.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print('Build1');
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Cart'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 🧾 Cart List
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.grey.shade100,
                      margin: EdgeInsets.symmetric(vertical: 8.h),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Image.asset('assets/images/laundry 2.png'),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dress',
                                  style: TextStyle(
                                    color: MyAppColors.blue,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          '\$2',
                                          style: TextStyle(
                                            color: MyAppColors.red,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: 'Roboto',
                                          ),
                                        ),
                                        15.horizontalSpace,
                                      ],
                                    ),
                                   // Consumer<CounterProvider>(
                                    //  builder: (context, counterProvider, child) {
                                       // return
                        Row(
                                          children: [
                                            InkWell(
                                              child: const Icon(Icons.remove_circle),
                                              onTap: () {
                                                ref.read(Counter.notifier).state--;
                                               // counterProvider.decrement();
                                              },
                                            ),
                                            10.horizontalSpace,
                                            Consumer(builder:
                                            (context , ref , child) {
                                              final count=ref.watch(Counter);
                                              print('build2');
                                              return  Text(count.toString());
                                            }),
                                                //'${counterProvider.counter}'
                                            10.horizontalSpace,
                                            InkWell(
                                              child: const Icon(Icons.add_circle),
                                              onTap: () {
                                                ref.read(Counter.notifier).state++;
                                               // counterProvider.increment();
                                              },
                                            ),
                                          ],
                                        ),
                                     // },
                                   // ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomContainer(text: 'Wash'),
                                CustomContainer(text: 'Ironing'),
                                CustomContainer(text: 'Dry'),
                                CustomContainer(text: 'Cleaning'),

                              ],
                            ),
                          ),

                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
20.verticalSpace,
            //  Bottom bar (SafeArea prevents hiding on landscape)
            SafeArea(child: _buildBottomBar(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      width: double.infinity,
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
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Row(
              children: [
                Image.asset('assets/images/Group.png'),
                10.horizontalSpace,
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(
                    'Total',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      fontSize: 16.sp,
                    ),
                  ),
                  Text(
                    '8 Items',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w800,
                      fontSize: 16.sp,
                    ),
                  ),
                ]),
              ],
            ),
            Column(
              children: [
                Text(
                  'Cost',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w400,
                    fontSize: 16.sp,
                  ),
                ),
                Text(
                  '18\$',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w800,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ]),
          12.verticalSpace,
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderDetail()),
              );
            },
            child: Container(
              width: double.infinity,
              height: 54.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: MyAppColors.primarycolor,
              ),
              child: Center(
                child: Text(
                  'Add to Cart',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Roboto',
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          10.verticalSpace,
        ],
      ),
    );
  }
}

// Reusable service container
class CustomContainer extends StatelessWidget {
  final String text;

  const CustomContainer({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68.w,
      height: 40.h,
      decoration: BoxDecoration(
        border: Border.all(
          color: MyAppColors.blue,
          width: 1.w,
        ),
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: MyAppColors.blue,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
            fontFamily: 'Roboto',
          ),
        ),
      ),
    );
  }
}
