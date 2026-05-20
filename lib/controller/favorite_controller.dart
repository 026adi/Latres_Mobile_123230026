import 'package:get/get.dart';

import '../model/tv_show_model.dart';
import '../service/hive_service.dart';

class FavoriteController extends GetxController {

  var favorites = <TvShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    loadFavorites();
  }

  void loadFavorites() {

    favorites.value =
        HiveService.getFavorites();
  }

  void removeFavorite(int id) {

    HiveService.removeFavorite(id);

    loadFavorites();
  }
}