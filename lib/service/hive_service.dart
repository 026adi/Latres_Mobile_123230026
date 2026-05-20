import 'package:hive/hive.dart';

import '../model/tv_show_model.dart';

class HiveService {

  static Box<TvShowModel> favoriteBox =
      Hive.box<TvShowModel>('favorites');

  // ADD FAVORITE
  static void addFavorite(TvShowModel show) {

    favoriteBox.put(show.id, show);
  }

  // REMOVE FAVORITE
  static void removeFavorite(int id) {

    favoriteBox.delete(id);
  }

  // GET ALL FAVORITES
  static List<TvShowModel> getFavorites() {

    return favoriteBox.values.toList();
  }

  // CHECK FAVORITE
  static bool isFavorite(int id) {

    return favoriteBox.containsKey(id);
  }
}