import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive/home_screen.dart';
import 'package:responsive/pages/cart_page.dart';
import 'package:responsive/screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return 
    ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'First Method',
          home: child,
        );
      },
      child:const CartPage(),
    );


    // MaterialApp(
    //   title: 'Flutter Demo',
    //   theme: ThemeData(
    //     colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    //     useMaterial3: true,
    //   ),
    //   home: const Responsive(),
    // );
  }
}

class Responsive extends StatelessWidget {
  const Responsive({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    // Color bgColor = screenWidth < 600
    //     ? Colors.blue
    //     : screenWidth < 1200
    //         ? Colors.green
    //         : Colors.orange;
    // double buttoWidth = screenWidth < 600
    //     ? 200
    //     : screenWidth < 1200
    //         ? 300
    //         : 400;

    List<Widget> _buildContent() {
      return [
        Icon(Icons.emoji_emotions, size: screenWidth * 0.2),
        SizedBox(height: screenHeight * 0.02),
        Text(
          'This is a responsive layout',
          style: TextStyle(fontSize: screenWidth * 0.03),
        ),
        SizedBox(height: screenHeight * 0.02, width: screenWidth * 0.01),
        Text(
          'This is a responsive layout',
          style: TextStyle(fontSize: screenWidth * 0.03),
        ),
      ];
    }

    return Scaffold(
      //  backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('Responsive Design Example'),
      ),
      body: const HomeScreen(),
      //  Center(
      //   child:screenWidth < 600?
      //   Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: _buildContent(),
      //   ):Row(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: _buildContent(),
      //   )

      //  ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
      //  fixedSize: Size(screenWidth*0.5, 50),

      //  ), child: const Text('Click Me'),

      //  Text('This is a responsive layout',
      //   style: TextStyle(fontSize: screenWidth * 0.05),),
      //)
      //  LayoutBuilder(
      //   builder: (context, constraints) {
      //     if (constraints.maxWidth < 600) {
      //       return const Center(
      //         child: Text('This is a mobile layout'),
      //       );
      //     } else if (constraints.maxWidth < 1200) {
      //       return const Center(
      //         child: Text('This is a tablet layout'),
      //       );
      //     } else {
      //       return const Center(
      //         child: Text('This is a desktop layout'),
      //       );
      //     }
      //   },
      //  ),
    );
  }
}
