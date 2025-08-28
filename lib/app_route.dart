
import 'package:get/get.dart';
import 'package:untitled2/splash_screen/screen/splash_screen.dart';

class AppRoute {
  static String splashScreen = '/splashScreen';


  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => SplashScreen()),

  ];
}
