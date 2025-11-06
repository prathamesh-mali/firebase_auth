import 'package:firebase_auth_demo/features/sign_login/presentation/binding/bindings.dart';
import 'package:firebase_auth_demo/features/sign_login/presentation/pages/login.dart';
import 'package:firebase_auth_demo/features/sign_login/presentation/pages/sign.dart';
import 'package:firebase_auth_demo/features/sign_login/presentation/pages/welcome_home.dart';
import 'package:get/get.dart';

class Routes {
  static const String signInScreen = '/sign-in';
  static const String loginScreen = '/login';
  static const String welcomeHomeScreen = '/welcome-home';
}

class AppRoutes {
  static final pages = [
    GetPage(
      name: Routes.signInScreen,
      page: () => const SignInScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.loginScreen,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.welcomeHomeScreen,
      page: () => const WelcomeHomeScreen(),
      binding: AuthBinding(),
    ),
  ];
}
