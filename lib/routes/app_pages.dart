import 'package:get/get.dart';

import '../pages/login_page.dart';
import '../pages/main_page.dart';
import '../pages/detail_page.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [

    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
    ),

    GetPage(
      name: AppRoutes.main,
      page: () => MainPage(),
    ),

    GetPage(
      name: AppRoutes.detail,
      page: () => DetailPage(),
    ),

  ];
}