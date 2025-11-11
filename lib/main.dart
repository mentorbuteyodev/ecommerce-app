import 'package:ecommerse_app/controller/auth_controler.dart';
import 'package:ecommerse_app/controller/navigation_controller.dart';
import 'package:ecommerse_app/controller/theme_controller.dart';
import 'package:ecommerse_app/utils/app_theme.dart';
import 'package:ecommerse_app/view/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  Get.put(ThemeController());
  Get.put(AuthController());
  Get.put(NavigationController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return GetMaterialApp(
      title: 'Fashion Store',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeController.theme,
      defaultTransition: Transition.fade,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
