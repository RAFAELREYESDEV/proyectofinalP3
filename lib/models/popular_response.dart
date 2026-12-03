import 'dart:convert';
import 'package:cinewave_app/models/models.dart';

class PopularResponse {
  int page;
  List<Movie> movies;
  int totalPages;
  int totalResults;

  PopularResponse({
    required this.page,
    required this.movies,
    required this.totalPages,
    required this.totalResults,
  });

  factory PopularResponse.fromJson(String str) =>
      PopularResponse.fromMap(json.decode(str));

  factory PopularResponse.fromMap(Map<String, dynamic> json) => PopularResponse(
        page: json['page'] ?? 1,
        movies: json['results'] == null
            ? []
            : List<Movie>.from(json['results'].map((x) => Movie.fromMap(x))),
        totalPages: json['total_pages'] ?? 1,
        totalResults: json['total_results'] ?? 0,
      );
}
