import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScreenUtilExplain extends StatelessWidget {
  const ScreenUtilExplain({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('ScreenUtil Example'),
      // ),
      body: Center(
        child: Column(

          children: [
            Text(
              'using ScreenUtilInit',
              //نستخدم مع  fontSize: 00.sp
              style: TextStyle(fontSize: 20.sp),
            ),
            SizedBox(height: 10.h),
            Container(
              width: 100.w,
              height: 50.h,
              color: Colors.blue,
            ),
            SizedBox(height: 10.h),
            Container(
              width: ScreenUtil().setWidth(50),
              height: ScreenUtil().setHeight(100),
              color: Colors.red,
            ),
            SizedBox(height: 10.h),
            //If you want to display a rectangle:مستطيل
            Container(
              width: 50.w,
              height: 50.h,
              color: Colors.yellow,
            ),
            SizedBox(height: 10.h),
            //If you want to display a square based on width:
            Container(
              width: 50.w,
              height: 50.w,
              color: Colors.green,
            ),
            SizedBox(height: 10.h),
            //If you want to display a square based on height:
            Container(
              width: 50.h,
              height: 50.h,
              color: Colors.purple,
            ),
            SizedBox(height: 10.h),
            //If you want to display a square based on minimum(height, width):
            //.r for radius and square
            Container(
              width: 50.r,
              height: 50.r,
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}
