import 'package:flutter/material.dart';
import 'package:responsive/responsive_layout.dart';
import 'package:responsive/widgets/mobile_cart.dart';
import 'package:responsive/widgets/tablet_cart.dart';
import 'package:responsive/widgets/web_cart.dart'; // استيراد الملف المساعد

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سلة المشتريات')),
      // استخدام ResponsiveContainer للتعامل مع جميع الأجهزة
      body: const ResponsiveContainer(
        
        // 1. تصميم الهاتف (Mobile)
        mobile: MobileCartLayout(), 
        
        // 2. تصميم التابلت (Tablet) - اختياري، يمكن استخدام نفس تصميم الهاتف مع قيود عرض
        tablet: TabletCartLayout(), 
        
        // 3. تصميم الويب/الديسكتوب (Web) - اختياري، تصميم مختلف بالكامل
        web: WebCartLayout(),
      ),
    );
  }
}

// =====================================================================
// أمثلة لتخطيطات كل شاشة (يتم وضع هذه Widgets في مجلدات منفصلة)
// =====================================================================

