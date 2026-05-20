import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController controller =
      Get.put(HomeController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      appBar: AppBar(

        backgroundColor: Colors.black,

        elevation: 0,

        title: const Text(

          'Skuy Nonton!',

          style: TextStyle(

            color: Colors.white,

            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx(() {

        if (controller.isLoading.value) {

          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return GridView.builder(

          padding: const EdgeInsets.all(12),

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

            crossAxisCount: 2,

            crossAxisSpacing: 12,

            mainAxisSpacing: 12,

            childAspectRatio: 0.62,
          ),

          itemCount: controller.tvShows.length,

          itemBuilder: (context, index) {

            final show =
                controller.tvShows[index];

            return GestureDetector(

              onTap: () {

                Get.toNamed(

                  AppRoutes.detail,

                  arguments: show.id,
                );
              },

              child: Container(

                decoration: BoxDecoration(

                  color: const Color(0xFF1E1E1E),

                  borderRadius:
                      BorderRadius.circular(16),
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Expanded(

                      child: ClipRRect(

                        borderRadius:
                            const BorderRadius.vertical(

                          top: Radius.circular(16),
                        ),

                        child: Image.network(

                          show.image,

                          width: double.infinity,

                          fit: BoxFit.cover,

                          errorBuilder:
                              (context, error, stackTrace) {

                            return Container(

                              color: Colors.grey,

                              child: const Icon(
                                Icons.broken_image,
                                color: Colors.white,
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    Padding(

                      padding: const EdgeInsets.all(8),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          Text(

                            show.name,

                            maxLines: 1,

                            overflow:
                                TextOverflow.ellipsis,

                            style: const TextStyle(

                              color: Colors.white,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Row(

                            children: [

                              const Icon(

                                Icons.star,

                                color: Colors.amber,

                                size: 16,
                              ),

                              const SizedBox(width: 4),

                              Text(

                                show.rating.toString(),

                                style: const TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}