import 'package:get/get.dart';

import '../model/tv_show_model.dart';
import '../service/api_service.dart';

class HomeController extends GetxController {

  var isLoading = true.obs;

  var tvShows = <TvShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    fetchTvShows();
  }

  void fetchTvShows() async {

    try {

      isLoading(true);

      final result =
          await ApiService.getTvShows();

      tvShows.assignAll(result);

    } catch (e) {

      Get.snackbar(
        'Error',
        e.toString(),
      );

    } finally {

      isLoading(false);

    }
  }
}