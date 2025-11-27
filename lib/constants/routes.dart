import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/screens/login_screen.dart';


class Pages {
  static Transition get _routeTransition => Transition.fade;
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Get.routing.args = settings.arguments;
    switch (settings.name) {
      // case LoginScreen.routeName:
      //   return GetPageRoute(
      //     settings: settings,
      //     page: () => const LoginScreen(),
      //     // binding: SplashBindings(),
      //     transition: _routeTransition,
      //   );
    
      default:
        return null;
    }
  }
}
