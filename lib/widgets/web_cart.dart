

// تخطيط الويب/الديسكتوب: يمكن أن يحتوي على شريط جانبي ثابت
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive/responsive_layout.dart';
import 'package:responsive/widgets/tablet_cart.dart';

class WebCartLayout extends StatelessWidget {
  const WebCartLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // شريط جانبي ثابت على اليسار
        Container(
          width: 200.w, // عرض ثابت على اليسار
          color: Colors.blueGrey,
          child: const Center(child: Text('القائمة')),
        ),
        // المحتوى الرئيسي
        Expanded(
          child: Center(
            child: Container(
              width: kWebBreakPoint.w, // تقييد العرض لوسط الشاشة
              child: const TabletCartLayout(), // يمكن إعادة استخدام تخطيط التابلت
            ),
          ),
        ),
      ],
    );
  }
}