import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/favorite_controller.dart';
import '../routes/app_routes.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});

  final FavoriteController controller =
      Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      appBar: AppBar(

        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(

          'Daftar Favorit',

          style: TextStyle(
            color: Colors.white,
          ),
        ),

        centerTitle: true,
      ),

      body: Obx(() {

        if (controller.favorites.isEmpty) {

          return const Center(

            child: Text(

              'Belum ada favorite',

              style: TextStyle(
                color: Colors.white,
              ),
            ),
          );
        }

        return ListView.builder(

          padding: const EdgeInsets.all(12),

          itemCount:
              controller.favorites.length,

          itemBuilder: (context, index) {

            final show =
                controller.favorites[index];

            return Container(

              margin:
                  const EdgeInsets.only(bottom: 12),

              decoration: BoxDecoration(

                color: const Color(0xFF1E1E1E),

                borderRadius:
                    BorderRadius.circular(16),
              ),

              child: ListTile(

                onTap: () {

                  Get.toNamed(

                    AppRoutes.detail,

                    arguments: show.id,
                  );
                },

                leading: ClipRRect(

                  borderRadius:
                      BorderRadius.circular(10),

                  child: Image.network(

                    show.image,

                    width: 55,

                    height: 80,

                    fit: BoxFit.cover,
                  ),
                ),

                title: Text(

                  show.name,

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                subtitle: Row(

                  children: [

                    const Icon(

                      Icons.star,

                      color: Colors.amber,

                      size: 16,
                    ),

                    const SizedBox(width: 5),

                    Text(

                      show.rating.toString(),

                      style: const TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),

                trailing: IconButton(

                  onPressed: () {

                    controller.removeFavorite(
                      show.id,
                    );
                  },

                  icon: const Icon(

                    Icons.delete,

                    color: Color(0xFFFF443A),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}