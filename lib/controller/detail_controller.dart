import 'package:get/get.dart';

import '../model/tv_show_model.dart';
import '../service/api_service.dart';
import '../service/hive_service.dart';

import 'favorite_controller.dart';

class DetailController extends GetxController {
  var isLoading = true.obs;

  Rxn<TvShowModel> show = Rxn<TvShowModel>();

  var isFavorite = false.obs;

  late int showId;

  @override
  void onInit() {
    super.onInit();

    showId = Get.arguments;

    fetchDetailShow();
  }

  void fetchDetailShow() async {
    try {
      isLoading(true);

      final result = await ApiService.getDetailShow(showId);

      show.value = result;

      checkFavorite();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void toggleFavorite() {
    if (show.value == null) return;

    if (isFavorite.value) {
      HiveService.removeFavorite(show.value!.id);
    } else {
      HiveService.addFavorite(show.value!);
    }

    checkFavorite();

    // REFRESH FAVORITE PAGE
    if (Get.isRegistered<FavoriteController>()) {
      Get.find<FavoriteController>().loadFavorites();
    }
  }

  void checkFavorite() {
    isFavorite.value = HiveService.isFavorite(showId);
  }
}
