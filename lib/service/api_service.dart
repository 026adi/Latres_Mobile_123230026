import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/tv_show_model.dart';

class ApiService {

  static const String baseUrl =
      'https://api.tvmaze.com';

  // GET ALL TV SHOWS
  static Future<List<TvShowModel>> getTvShows() async {

    final response = await http.get(
      Uri.parse('$baseUrl/shows'),
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((show) => TvShowModel.fromJson(show))
          .toList();

    } else {

      throw Exception(
        'Failed to load TV Shows',
      );
    }
  }

  // GET DETAIL TV SHOW
  static Future<TvShowModel> getDetailShow(int id) async {

    final response = await http.get(
      Uri.parse('$baseUrl/shows/$id'),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return TvShowModel.fromJson(data);

    } else {

      throw Exception(
        'Failed to load Detail Show',
      );
    }
  }
}