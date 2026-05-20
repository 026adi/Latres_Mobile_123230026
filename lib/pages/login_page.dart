import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/auth_controller.dart';
import '../routes/app_routes.dart';
import '../service/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  final AuthController controller =
      Get.put(AuthController());

  @override
  void initState() {
    super.initState();

    checkLogin();
  }

  void checkLogin() async {

    bool isLogin =
        await AuthService.isLoggedIn();

    if (isLogin) {

      Get.offAllNamed(
        AppRoutes.main,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.symmetric(
            horizontal: 30,
          ),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(

                Icons.movie,

                color: Color(0xFFFF443A),

                size: 90,
              ),

              const SizedBox(height: 10),

              const Text(

                'NontonSkuy!',

                style: TextStyle(

                  color: Colors.white,

                  fontSize: 24,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              TextField(

                controller:
                    controller.usernameController,

                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(

                  hintText: 'Username',

                  hintStyle: const TextStyle(
                    color: Colors.grey,
                  ),

                  prefixIcon: const Icon(
                    Icons.person,
                    color: Colors.grey,
                  ),

                  filled: true,

                  fillColor: Colors.black,

                  contentPadding:
                      const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  enabledBorder: OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: BorderSide(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: const BorderSide(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(

                controller:
                    controller.passwordController,

                obscureText: true,

                style: const TextStyle(
                  color: Colors.white,
                ),

                decoration: InputDecoration(

                  hintText: 'Password',

                  hintStyle: const TextStyle(
                    color: Colors.grey,
                  ),

                  prefixIcon: const Icon(
                    Icons.lock,
                    color: Colors.grey,
                  ),

                  filled: true,

                  fillColor: Colors.black,

                  contentPadding:
                      const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  enabledBorder: OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: BorderSide(
                      color: Colors.grey.shade700,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: const BorderSide(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,

                height: 55,

                child: ElevatedButton(

                  onPressed: () {

                    controller.login();
                  },

                  style: ElevatedButton.styleFrom(

                    backgroundColor:
                        const Color(0xFFFF443A),

                    shape: RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),

                  child: const Text(

                    'Login',

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 16,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}