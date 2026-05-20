import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';
import '../service/auth_service.dart';

class AuthController extends GetxController {

  final usernameController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  void login() async {

    String username =
        usernameController.text.trim();

    String password =
        passwordController.text.trim();

    if (username.isEmpty ||
        password.isEmpty) {

      Get.snackbar(
        'Error',
        'Username dan Password wajib diisi',
      );

      return;
    }

    await AuthService.saveLogin(username);

    Get.offAllNamed(AppRoutes.main);
  }

  void logout() async {

    await AuthService.logout();

    Get.offAllNamed(AppRoutes.login);
  }
}