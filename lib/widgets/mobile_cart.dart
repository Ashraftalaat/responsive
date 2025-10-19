
// تخطيط الهاتف: يستخدم buildMobileTabletContent لتقييد العرض الأقصى
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive/responsive_layout.dart';

class MobileCartLayout extends StatelessWidget {
  const MobileCartLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return buildMobileTabletContent(
      child: ListView(
        padding: EdgeInsets.all(12.w),
        children: [
          Text('ملخص الطلب', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 10.h),
          // محتوى السلة في عمود واحد
          // ...
        ],
      ),
    );
  }
}