
// تخطيط التابلت: قد يعرض المحتوى في عمودين (للاستفادة من العرض الإضافي)
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabletCartLayout extends StatelessWidget {
  const TabletCartLayout({super.key});

  @override
  Widget build(BuildContext context) {
    // نستخدم الـ Row لتقسيم الشاشة على التابلت
    return Padding(
      padding: EdgeInsets.all(20.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 70% للعناصر
          const Expanded(flex: 3, child: Text('قائمة المنتجات')),
          SizedBox(width: 20.w),
          // 30% لملخص الدفع
          const Expanded(flex: 1, child: Text('ملخص الدفع')),
        ],
      ),
    );
  }
}