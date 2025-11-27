import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:test_app/bindings/auth_binding.dart';
import 'package:test_app/constants/colors_constants.dart';
import 'package:test_app/constants/routes.dart';
import 'package:test_app/constants/theme.dart';
import 'package:test_app/screens/login_screen.dart';
import 'package:test_app/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize and register StorageService
  final storageService = StorageService();
  await storageService.init();
  Get.put<StorageService>(storageService, permanent: true);
  
  runApp(const MainApp());
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.custom
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = AppColors.kPrimaryColor
    ..backgroundColor = Colors.white
    ..indicatorColor = AppColors.kPrimaryColor
    ..textColor = AppColors.kPrimaryColor
    ..maskColor = Colors.black.withOpacity(0.5)
    ..userInteractions = false
    ..dismissOnTap = false
    ..successWidget = Icon(
      Icons.check_circle,
      color: AppColors.kPrimaryColor,
      size: 25.0,
    )
    ..errorWidget = Icon(
      Icons.error,
      color: AppColors.kPrimaryColor,
      size: 25.0,
    );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          // navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'LGH Consulting',
          theme: AppTheme.lightTheme,
          // initialRoute: LoginScreen.routeName,
          initialBinding: AuthBinding(),
          onGenerateRoute: Pages.onGenerateRoute,
          defaultTransition: Transition.rightToLeft,
          builder: EasyLoading.init(),
        );
      },
    );
  }
}
