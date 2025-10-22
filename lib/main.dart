import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:to_do_app/app/routes/app_pages.dart';
import 'package:to_do_app/app/theme/app_theme.dart';
import 'package:to_do_app/app/theme/themeControler.dart';

import 'utils/service/firebasenotification_service.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FirebasenotificationService frebasenotificationService=FirebasenotificationService();
  await frebasenotificationService.initialize();
  final ThemeController themeController=Get.put(ThemeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeController themeController=Get.find();
    return Obx(()=> GetMaterialApp(
      title: 'Todo',
      initialRoute: AppPages.initail,
      getPages: AppPages.routes,
      darkTheme: AppTheme.dark,
      themeMode: themeController.them,
      debugShowCheckedModeBanner: false,
    ));
  }
  
}
