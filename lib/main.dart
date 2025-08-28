import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();



  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  @override
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Test',
        getPages: AppRoute.routes,
        initialRoute: AppRoute.splashScreen,

        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
          ),
          textTheme:
          GoogleFonts.poppinsTextTheme(), // Apply Philosopher globally
          // If you want to customize it further:
          // textTheme: GoogleFonts.philosopherTextTheme(
          //   Theme.of(context).textTheme,
          // ),
        ),
        builder: EasyLoading.init(),
      ),
    );
  }
}
