import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// 1. تحديد نقاط التوقف (Breakpoints)
// هذه القيم تستخدم لتمييز نوع الجهاز بناءً على عرضه بالبكسل.
const double kTabletBreakPoint = 650;  // العرض الذي يعتبر بعده الجهاز تابلت
const double kWebBreakPoint = 900; // العرض الذي يعتبر بعده الجهاز ديسكتوب/ويب

// 2. تحديد العرض الأقصى لمركز المحتوى (لتجنب تضخم الواجهة على الشاشات الكبيرة)
const double kMaxContentWidth = 450; 

// ====================================================================
// A. Widget المساعدة: تستخدم لتطبيق القيود على جميع الصفحات
// ====================================================================

class ResponsiveContainer extends StatelessWidget {
  // المحتوى الذي يتم تمريره إلى الواجهة
  final Widget mobile; 
  final Widget? tablet;
  final Widget? web;

  const ResponsiveContainer({
    super.key,
    required this.mobile,
    this.tablet,
    this.web,
  });

  @override
  Widget build(BuildContext context) {
    // 3. استخدام LayoutBuilder للحصول على العرض الفعلي المتاح
    return LayoutBuilder(
      builder: (context, constraints) {
        final double screenWidth = constraints.maxWidth;

        // 4. تحديد نوع الجهاز بناءً على العرض
        if (screenWidth >= kWebBreakPoint && web != null) {
          // تصميم الويب/الديسكتوب
          return web!;
        } else if (screenWidth >= kTabletBreakPoint && tablet != null) {
          // تصميم التابلت
          return Center(
            child: SizedBox(
              // تقييد العرض ليكون أقصى حد 900px
              width: kWebBreakPoint, 
              child: tablet!,
            ),
          );
        } else {
          // تصميم الهاتف (Mobile)
          return mobile;
        }
      },
    );
  }
}

// ====================================================================
// B. دالة مساعد لإدارة البنية في الهاتف (الأكثر استخداماً)
// ====================================================================

// هذه الدالة تطبق قيود العرض الأقصى للهاتف والتابلت معاً
Widget buildMobileTabletContent({required Widget child, bool restrictWidth = true}) {
  return Center(
    child: Container(
      // تطبيق الحد الأقصى للعرض (450 بكسل) على الأجهزة العريضة مثل التابلت،
      // لضمان عدم تضخم العناصر.
      width: restrictWidth ? kMaxContentWidth.w : Get.width, 
      child: child,
    ),
  );
}



//import 'package:flutter/material.dart';
// class ResponsiveLayout extends StatelessWidget {
//   final Widget? desktop;
//   final Widget? tablet;
//   final Widget mobile;
//   const ResponsiveLayout(
//       {super.key, this.desktop, this.tablet, required this.mobile});
//   @override
//   Widget build(BuildContext context) {
//     final Size size = MediaQuery.of(context).size;
//     if (size.width >= 1100 && desktop != null) {
//       return desktop!;
//     } else if (size.width >= 650 && tablet != null) {
//       return tablet!;
//     } else {
//       return mobile;
//     }
//   }
// }
