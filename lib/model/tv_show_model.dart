import 'package:hive/hive.dart';

part 'tv_show_model.g.dart';

@HiveType(typeId: 0)
class TvShowModel extends HiveObject {

  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String image;

  @HiveField(3)
  double rating;

  @HiveField(4)
  List<String> genres;

  @HiveField(5)
  String summary;

  TvShowModel({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.genres,
    required this.summary,
  });

  factory TvShowModel.fromJson(Map<String, dynamic> json) {

    return TvShowModel(

      id: json['id'] ?? 0,

      name: json['name'] ?? '',

      image: json['image'] != null
          ? json['image']['medium'] ?? ''
          : '',

      rating: json['rating'] != null
          ? (json['rating']['average'] ?? 0).toDouble()
          : 0.0,

      genres: List<String>.from(json['genres'] ?? []),

      summary: json['summary'] ?? '',

    );
  }
}