import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

import '../controller/detail_controller.dart';

class DetailPage extends StatelessWidget {
  DetailPage({super.key});

  final DetailController controller =
      Get.put(DetailController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      body: Obx(() {

        if (controller.isLoading.value) {

          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final show = controller.show.value;

        if (show == null) {

          return const Center(

            child: Text(

              'Data tidak ditemukan',

              style: TextStyle(
                color: Colors.white,
              ),
            ),
          );
        }

        return SingleChildScrollView(

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Stack(

                children: [

                  SizedBox(

                    width: double.infinity,

                    height: 500,

                    child: Image.network(

                      show.image,

                      fit: BoxFit.cover,

                      errorBuilder:
                          (context, error, stackTrace) {

                        return Container(

                          color: Colors.grey,

                          child: const Center(

                            child: Icon(

                              Icons.broken_image,

                              size: 100,

                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Container(

                    height: 500,

                    decoration: BoxDecoration(

                      gradient: LinearGradient(

                        begin: Alignment.topCenter,

                        end: Alignment.bottomCenter,

                        colors: [

                          Colors.black.withOpacity(0.2),

                          Colors.black.withOpacity(0.9),
                        ],
                      ),
                    ),
                  ),

                  SafeArea(

                    child: Padding(

                      padding: const EdgeInsets.all(16),

                      child: Row(

                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: [

                          CircleAvatar(

                            backgroundColor:
                                Colors.black54,

                            child: IconButton(

                              onPressed: () {

                                Get.back();
                              },

                              icon: const Icon(

                                Icons.arrow_back,

                                color: Colors.white,
                              ),
                            ),
                          ),

                          Obx(() {

                            return CircleAvatar(

                              backgroundColor:
                                  Colors.black54,

                              child: IconButton(

                                onPressed: () {

                                  controller
                                      .toggleFavorite();
                                },

                                icon: Icon(

                                  controller
                                          .isFavorite
                                          .value
                                      ? Icons.favorite
                                      : Icons
                                          .favorite_border,

                                  color: Colors.white,
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),

                  Positioned(

                    bottom: 30,

                    left: 20,

                    right: 20,

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(

                          show.name,

                          style: const TextStyle(

                            color: Colors.white,

                            fontSize: 32,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(

                          children: [

                            const Icon(

                              Icons.star,

                              color: Colors.amber,

                              size: 20,
                            ),

                            const SizedBox(width: 5),

                            Text(

                              show.rating.toString(),

                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Text(

                          show.genres.join(', '),

                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),

                        const SizedBox(height: 20),

                        SizedBox(

                          width: double.infinity,

                          height: 50,

                          child: ElevatedButton(

                            onPressed: () {},

                            style:
                                ElevatedButton.styleFrom(

                              backgroundColor:
                                  const Color(
                                      0xFFFF443A),

                              shape:
                                  RoundedRectangleBorder(

                                borderRadius:
                                    BorderRadius.circular(
                                        12),
                              ),
                            ),

                            child: const Text(

                              'Nonton',

                              style: TextStyle(
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Padding(

                padding: const EdgeInsets.all(20),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(

                      'Overview',

                      style: TextStyle(

                        color: Colors.white,

                        fontSize: 22,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Html(

                      data: show.summary,

                      style: {

                        "body": Style(

                          color: Colors.white70,

                          fontSize: FontSize(16),
                        ),
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}