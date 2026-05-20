import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/auth_controller.dart';
import '../service/auth_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState
    extends State<ProfilePage> {

  final AuthController controller =
      Get.put(AuthController());

  String username = '';

  @override
  void initState() {
    super.initState();

    getUsername();
  }

  void getUsername() async {

    String result =
        await AuthService.getUsername();

    setState(() {

      username = result;

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      appBar: AppBar(

        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(

          'Profil',

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        centerTitle: true,
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const CircleAvatar(

              radius: 60,

              backgroundColor:
                  Color(0xFF2A2A2A),

              child: Icon(

                Icons.person,

                size: 60,

                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            Text(

              username,

              style: const TextStyle(

                color: Colors.white,

                fontSize: 24,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(

              'Mahasiswa Informatika',

              style: TextStyle(

                color: Colors.white70,

                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            const Text(

              'Kesan: Praktikum mobile sangat seru dan menantang 😭',

              textAlign: TextAlign.center,

              style: TextStyle(

                color: Colors.white70,

                fontSize: 15,
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(

              width: double.infinity,

              height: 50,

              child: ElevatedButton(

                onPressed: () {

                  controller.logout();
                },

                style: ElevatedButton.styleFrom(

                  backgroundColor:
                      const Color(0xFFFF443A),

                  shape: RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(16),
                  ),
                ),

                child: const Text(

                  'Logout',

                  style: TextStyle(

                    color: Colors.white,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}